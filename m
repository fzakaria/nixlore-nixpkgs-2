From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/pam: add pwquality integration
Date: Mon, 07 Feb 2022 22:15:34 +0000
Message-ID: <158513.patch.d1a069c8d3bd@nixpkgs.nixlore.dev>
In-Reply-To: <158513@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513/commits/d1a069c8d3bd51fa23b2948261e0b835fd12dee6
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/security/pam.nix                | 104 ++++++
 nixos/modules/security/pwquality/default.nix  |  53 +++
 .../pwquality/pwquality-conf-format.nix       | 316 ++++++++++++++++++
 4 files changed, 474 insertions(+)
 create mode 100644 nixos/modules/security/pwquality/default.nix
 create mode 100644 nixos/modules/security/pwquality/pwquality-conf-format.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 457d7923fd63..2a4f378d9e8f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -397,6 +397,7 @@
   ./security/pam_mount.nix
   ./security/please.nix
   ./security/polkit.nix
+  ./security/pwquality
   ./security/rngd.nix
   ./security/rtkit.nix
   ./security/soteria.nix
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index c10449454c50..a8750e14c496 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -123,6 +123,8 @@ let
   package = config.security.pam.package;
   parentConfig = config;
 
+  pwqualityConf = import ./pwquality/pwquality-conf-format.nix { inherit pkgs lib; };
+
   pamOpts =
     { config, name, ... }:
     let
@@ -202,6 +204,61 @@ let
           '';
         };
 
+        pwquality = {
+          enable = lib.mkOption {
+            default = config.security.pam.pwquality.enable;
+            defaultText = lib.literalExpression "config.security.pam.pwquality.enable";
+            type = lib.types.bool;
+            description = ''
+              Enable PAM pwquality system for this service to enforce complex passwords.
+            '';
+          };
+
+          package = lib.mkOption {
+            default = config.security.pwquality.package;
+            defaultText = lib.literalExpression "config.security.pwquality.package";
+            type = lib.types.package;
+            description = ''
+              The libpwquality package to use.
+            '';
+          };
+
+          control = lib.mkOption {
+            default = config.security.pam.pwquality.control;
+            defaultText = lib.literalExpression "config.security.pam.pwquality.control";
+            type = lib.types.enum [
+              "required"
+              "requisite"
+              "sufficient"
+              "optional"
+            ];
+            description = ''
+              This option sets pam "control".
+              If you want to have multi factor authentication, use "required".
+              If you want to use U2F device instead of regular password, use "sufficient".
+
+              Read {manpage}`pam.conf(5)` for better understanding of this option.
+            '';
+          };
+
+          settings = lib.mkOption {
+            default = config.security.pam.pwquality.settings;
+            defaultText = lib.literalExpression "config.security.pam.pwquality.settings";
+            type = pwqualityConf.type;
+            apply = pwqualityConf.pamApply;
+            description = ''
+              Config options for {manpage}`pam_pwquality(8)` for this service.
+
+              Inherits default values from
+              [](#opt-security.pam.pwquality.settings),
+              which itself inherits from [](#opt-security.pwquality.settings).
+              Setting values here exclusively control
+              {manpage}`pam_pwquality(8)` for only this service.
+              See {manpage}`pwquality.conf(5)` man page for available options.
+            '';
+          };
+        };
+
         u2fAuth = lib.mkOption {
           default = config.security.pam.u2f.enable;
           defaultText = lib.literalExpression "config.security.pam.u2f.enable";
@@ -1174,6 +1231,14 @@ let
                 control = "sufficient";
                 modulePath = "${config.systemd.package}/lib/security/pam_systemd_home.so";
               }
+              {
+                # before pam_unix.so
+                name = "pwquality";
+                enable = cfg.pwquality.enable;
+                control = cfg.pwquality.control;
+                modulePath = "${lib.getLib cfg.pwquality.package}/lib/security/pam_pwquality.so";
+                settings = cfg.pwquality.settings;
+              }
               {
                 name = "unix";
                 control = "sufficient";
@@ -1181,6 +1246,9 @@ let
                 settings = {
                   nullok = true;
                   yescrypt = true;
+                  # receive updated password from libpwquality pam (if set)
+                  # https://github.com/libpwquality/libpwquality/blob/c040bf552a1e7fb2541ce018e7f2028758cc16ec/doc/man/pam_pwquality.8.pod#examples
+                  use_authtok = cfg.pwquality.enable;
                 };
               }
               {
@@ -1856,6 +1924,41 @@ in
       };
     };
 
+    security.pam.pwquality = {
+      enable = lib.mkEnableOption "`pam_pwquality` system to enforce complex passwords";
+
+      control = lib.mkOption {
+        default = "required";
+        type = lib.types.enum [
+          "required"
+          "requisite"
+          "sufficient"
+          "optional"
+        ];
+        description = ''
+          This option sets pam "control".
+          If you want to have multi factor authentication, use "required".
+          If you want to use U2F device instead of regular password, use "sufficient".
+
+          Read {manpage}`pam.conf(5)` for better understanding of this option.
+        '';
+      };
+
+      settings = lib.mkOption {
+        default = config.security.pwquality.settings;
+        defaultText = lib.literalExpression "config.security.pwquality.settings";
+        type = pwqualityConf.type;
+        description = ''
+          Config options for {manpage}`pam_pwquality(8)`.
+
+          Inherits default values from [](#opt-security.pwquality.settings) for
+          global common configuration of libpwquality.
+          Setting values here exclusively control {manpage}`pam_pwquality(8)`.
+          See {manpage}`pwquality.conf(5)` for available options.
+        '';
+      };
+    };
+
     security.pam.u2f = {
       enable = lib.mkOption {
         default = false;
@@ -2295,6 +2398,7 @@ in
       ++ lib.optionals config.security.pam.enableOTPW [ pkgs.otpw ]
       ++ lib.optionals config.security.pam.oath.enable [ pkgs.oath-toolkit ]
       ++ lib.optionals config.security.pam.p11.enable [ pkgs.pam_p11 ]
+      ++ lib.optionals config.security.pam.pwquality.enable [ config.security.pwquality.package ]
       ++ lib.optionals config.security.pam.enableFscrypt [ pkgs.fscrypt-experimental ]
       ++ lib.optionals config.security.pam.u2f.enable [ pkgs.pam_u2f ];
 
diff --git a/nixos/modules/security/pwquality/default.nix b/nixos/modules/security/pwquality/default.nix
new file mode 100644
index 000000000000..96b6fd3d0239
--- /dev/null
+++ b/nixos/modules/security/pwquality/default.nix
@@ -0,0 +1,53 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib) types;
+  cfg = config.security.pwquality;
+
+  conf = import ./pwquality-conf-format.nix { inherit pkgs lib; };
+in
+{
+  options = {
+    security.pwquality = {
+      package = lib.mkPackageOption pkgs "libpwquality" { };
+
+      writeGlobalSettings = lib.mkOption {
+        default = false;
+        type = lib.types.bool;
+        description = ''
+          Writes libpwquality config to {file}`/etc/security/pwquality.conf` for
+          use globally.
+        '';
+      };
+
+      settings = lib.mkOption {
+        description = ''
+          Config options for libpwquality components to reference and
+          additionally write to {file}`/etc/security/pwquality.conf` file if
+          [`writeGlobalSettings`](#opt-security.pwquality.settings) is used.
+          See {manpage}`pwquality.conf(5)` man page for available options.
+        '';
+        default = { };
+        example = lib.literalExpression ''
+          {
+            minlen = 10;
+            # require each class: lowercase uppercase digit and symbol/other
+            minclass = 4;
+            badwords = [ "foobar" "hunter42" "password" ];
+            enforce_for_root = true;
+          }
+        '';
+        type = conf.type;
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.writeGlobalSettings {
+    environment.etc."security/pwquality.conf".source = conf.generate "pwquality.conf" cfg.settings;
+  };
+}
diff --git a/nixos/modules/security/pwquality/pwquality-conf-format.nix b/nixos/modules/security/pwquality/pwquality-conf-format.nix
new file mode 100644
index 000000000000..0efdca40bd75
--- /dev/null
+++ b/nixos/modules/security/pwquality/pwquality-conf-format.nix
@@ -0,0 +1,316 @@
+{ pkgs, lib, ... }:
+
+let
+  inherit (lib) types;
+in
+
+{
+  type = types.submodule {
+    freeformType =
+      with types;
+      (attrsOf (
+        nullOr (oneOf [
+          str
+          int
+          bool
+          (listOf str)
+        ])
+      ))
+      // {
+        description = "settings option";
+      };
+
+    options = {
+      difok = lib.mkOption {
+        type = types.nullOr types.int;
+        default = null;
+        example = 1;
+        description = ''
+          Number of characters in the new password that must not be present in
+          the old password.
+
+          The special value of `0` disables all checks of similarity of the new
+          password with the old password except the new password being exactly
+          the same as the old one.
+        '';
+      };
+
+      minlen = lib.mkOption {
+        type = types.nullOr (
+          types.addCheck types.int (x: x >= 6)
+          // {
+            name = "positiveIntMinSix";
+            description = "positive integer >= 6";
+          }
+        );
+        default = null;
+        example = 8;
+        description = ''
+          The minimum acceptable size for the new password. In addition to the
+          number of characters in the new password, credit (up to the individual
+          credit setting in length) is given for each different kind of
+          character (other, upper, lower and digit). Set the individual credit
+          settings to `0` or negative to have `minlen` count as true length of
+          the new password in characters.
+
+          Note that there is a pair of length limits also in Cracklib, which is
+          used for dictionary checking, a "way too short" limit of `4` which is
+          hard coded in and a build time defined limit (`6`) that will be checked
+          without reference to `minlen`.
+
+          Cannot be set to lower value than `6`.
+
+        '';
+      };
+
+      dcredit = lib.mkOption {
+        type = types.nullOr types.int;
+        default = null;
+        example = 0;
+        description = ''
+          The maximum credit for having digits in the new password. If less than
+          `0` it is the minimum number of digits in the new password.
+        '';
+      };
+
+      ucredit = lib.mkOption {
+        type = types.nullOr types.int;
+        default = null;
+        example = 0;
+        description = ''
+          The maximum credit for having uppercase characters in the new
+          password. If less than `0` it is the minimum number of uppercase
+          characters in the new password.
+        '';
+      };
+
+      lcredit = lib.mkOption {
+        type = types.nullOr types.int;
+        default = null;
+        example = 0;
+        description = ''
+          The maximum credit for having lowercase characters in the new
+          password. If less than `0` it is the minimum number of lowercase
+          characters in the new password.
+        '';
+      };
+
+      ocredit = lib.mkOption {
+        type = types.nullOr types.int;
+        default = null;
+        example = 0;
+        description = ''
+          The maximum credit for having other characters in the new password. If
+          less than `0` it is the minimum number of other characters in the new
+          password.
+        '';
+      };
+
+      minclass = lib.mkOption {
+        type = types.nullOr types.int;
+        default = null;
+        example = 0;
+        description = ''
+          The minimum number of required classes of characters for the new
+          password (digits, uppercase, lowercase, others).
+        '';
+      };
+
+      maxrepeat = lib.mkOption {
+        type = types.nullOr types.ints.unsigned;
+        default = null;
+        example = 0;
+        description = ''
+          The maximum number of allowed same consecutive characters in the new
+          password.
+
+          The check is disabled if the value is `0`.
+        '';
+      };
+
+      maxsequence = lib.mkOption {
+        type = types.nullOr types.ints.unsigned;
+        default = null;
+        example = 0;
+        description = ''
+          The maximum length of monotonic character sequences in the new
+          password. Examples of such sequence are '12345' or 'fedcb'. Note that
+          most such passwords will not pass the simplicity check unless the
+          sequence is only a minor part of the password.
+
+          The check is disabled if the value is `0`.
+        '';
+      };
+
+      maxclassrepeat = lib.mkOption {
+        type = types.nullOr types.ints.unsigned;
+        default = null;
+        example = 0;
+        description = ''
+          The maximum number of allowed consecutive characters of the same class
+          in the new password.
+
+          The check is disabled if the value is `0`.
+        '';
+      };
+
+      gecoscheck = lib.mkOption {
+        type = types.nullOr types.ints.unsigned;
+        default = null;
+        example = 0;
+        description = ''
+          If nonzero, check whether the words longer than `3` characters from
+          the *GECOS* field of the user's {manpage}`passwd(5)` entry are
+          contained in the new password.
+
+          The check is disabled if the value is `0`.
+        '';
+      };
+
+      dictcheck = lib.mkOption {
+        type = types.nullOr types.ints.unsigned;
+        default = null;
+        example = 1;
+        description = ''
+          If nonzero, check whether the password (with possible modifications)
+          matches a word in a dictionary.
+
+          Currently the dictionary check is performed using the `cracklib`
+          library.
+        '';
+      };
+
+      usercheck = lib.mkOption {
+        type = types.nullOr types.ints.unsigned;
+        default = null;
+        example = 1;
+        description = ''
+          If nonzero, check whether the password (with possible modifications)
+          contains the user name in some form.
+
+          It is not performed for user names shorter than `3` characters.
+        '';
+      };
+
+      usersubstr = lib.mkOption {
+        type = types.nullOr types.ints.unsigned;
+        default = null;
+        example = 0;
+        description = ''
+          If greater than `3` (due to the minimum length in `usercheck`), check
+          whether the password contains a substring of at least *N* length in
+          some form.
+        '';
+      };
+
+      # as the description suggests internally it's only used for pam, but
+      # other tooling could rely upon it so best to keep in all pwquality config
+      enforcing = lib.mkOption {
+        type = types.nullOr types.ints.unsigned;
+        default = null;
+        example = 1;
+        description = ''
+          If nonzero, reject the password if it fails the checks, otherwise only
+          print the warning.
+
+          This setting applies only to the `pam_pwquality` module and possibly
+          other applications that explicitly change their behavior based on it.
+          It does not affect {manpage}`pwmake(1)` and {manpage}`pwscore(1)`.
+        '';
+      };
+
+      badwords = lib.mkOption {
+        type = types.nullOr (types.listOf types.str);
+        default = null;
+        example = [
+          "password"
+          "pass"
+          "hunter42"
+        ];
+        # adjust the description from "space separated" to reflect an actual
+        # list within nix
+        description = ''
+          A list of words that must not be contained in the password. These are
+          additional words to the `cracklib` dictionary check. This setting can
+          be also used by applications to emulate the `gecos` check for user
+          accounts that are not created yet.
+        '';
+      };
+
+      dictpath = lib.mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        example = "/usr/local/lib/pw_dict";
+        description = ''
+          Path to the `cracklib` dictionaries.
+          Default is to use the `cracklib` default.
+        '';
+      };
+
+      retry = lib.mkOption {
+        type = types.nullOr types.ints.unsigned;
+        default = null;
+        example = 1;
+        description = ''
+          Prompt user at most *N* times before returning with error.
+        '';
+      };
+
+      enforce_for_root = lib.mkOption {
+        type = types.nullOr types.bool;
+        default = null;
+        example = false;
+        description = ''
+          The module will return error on failed check even if the user
+          changing the password is `root`.
+
+          This option is off by default which means that just the message about
+          the failed check is printed but `root` can change the password anyway.
+          Note that `root` is not asked for an old password so the checks that
+          compare the old and new password are not performed.
+        '';
+      };
+
+      local_users_only = lib.mkOption {
+        type = types.nullOr types.bool;
+        default = null;
+        example = false;
+        description = ''
+          The module will not test the password quality for users that are not
+          present in the {file}`/etc/passwd` file. The module still asks for the
+          password so the following modules in the stack can use the
+          `use_authtok` ({manpage}`pam_unix(8)`) option.
+        '';
+      };
+    };
+  };
+
+  # filter out "unset" null cases and false which isn't a part of the format
+  baseFilter = settings: (lib.filterAttrs (_: v: v != null && v != false) settings);
+
+  generate =
+    name: settings:
+    # concatMapStrings rather than concatStringsSep to ensure last line also
+    # gets trailing newline for EOF
+    pkgs.writeText name (
+      lib.concatMapStrings (x: x + "\n") (
+        lib.mapAttrsToList (
+          name: value:
+          if value == true then
+            # just include name
+            name
+          else
+            # assert to be safe that false has been filtered
+            assert value != false;
+            # key value, toString handles lists in the correct way as simply
+            # space separated
+            "${name} = ${toString value}"
+        ) (baseFilter settings)
+      )
+    );
+
+  # explicitly convert internal lists to space separated strings matching
+  # internal pam config expectations in `moduleSettingsType` at the top of
+  # `nixos/modules/security/pam.nix`
+  pamApply = d: lib.mapAttrs (_: v: if lib.isList v then toString v else v) (baseFilter d);
+}
