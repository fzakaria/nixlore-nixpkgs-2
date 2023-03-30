From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] users-groups.nix: format with nixpkgs-fmt
Date: Thu, 30 Mar 2023 16:50:38 +0000
Message-ID: <223932.patch.034ae4044941@nixpkgs.nixlore.dev>
In-Reply-To: <223932@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932/commits/034ae4044941f507dcabd5f20753d6c786f925b6
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 450 ++++++++++++++------------
 1 file changed, 236 insertions(+), 214 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 3cbc2a07f487..b5cba759010c 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -10,10 +10,11 @@ let
   allowsLogin = hash:
     hash == "" # login without password
     || !(lib.elem hash
-      [ null   # password login disabled
-        "!"    # password login disabled
-        "!!"   # a variant of "!"
-        "*"    # password unset
+      [
+        null # password login disabled
+        "!" # password login disabled
+        "!!" # a variant of "!"
+        "*" # password unset
       ]);
 
   passwordDescription = ''
@@ -120,7 +121,7 @@ let
 
       extraGroups = mkOption {
         type = types.listOf types.str;
-        default = [];
+        default = [ ];
         description = lib.mdDoc "The user's auxiliary groups.";
       };
 
@@ -147,7 +148,7 @@ let
 
       pamMount = mkOption {
         type = with types; attrsOf str;
-        default = {};
+        default = { };
         description = lib.mdDoc ''
           Attributes for user's entry in
           {file}`pam_mount.conf.xml`.
@@ -174,7 +175,7 @@ let
 
       subUidRanges = mkOption {
         type = with types; listOf (submodule subordinateUidRange);
-        default = [];
+        default = [ ];
         example = [
           { startUid = 1000; count = 1; }
           { startUid = 100001; count = 65534; }
@@ -188,7 +189,7 @@ let
 
       subGidRanges = mkOption {
         type = with types; listOf (submodule subordinateGidRange);
-        default = [];
+        default = [ ];
         example = [
           { startGid = 100; count = 1; }
           { startGid = 1001; count = 999; }
@@ -302,7 +303,7 @@ let
 
       packages = mkOption {
         type = types.listOf types.package;
-        default = [];
+        default = [ ];
         example = literalExpression "[ pkgs.firefox pkgs.thunderbird ]";
         description = lib.mdDoc ''
           The set of packages that should be made available to the user.
@@ -314,9 +315,10 @@ let
     };
 
     config = mkMerge
-      [ { name = mkDefault name;
-          shell = mkIf config.useDefaultShell (mkDefault cfg.defaultUserShell);
-        }
+      [{
+        name = mkDefault name;
+        shell = mkIf config.useDefaultShell (mkDefault cfg.defaultUserShell);
+      }
         (mkIf config.isNormalUser {
           group = mkDefault "users";
           createHome = mkDefault true;
@@ -333,10 +335,9 @@ let
         (mkIf (!cfg.mutableUsers && config.initialHashedPassword != null) {
           hashedPassword = mkDefault config.initialHashedPassword;
         })
-        (mkIf (config.isNormalUser && config.subUidRanges == [] && config.subGidRanges == []) {
+        (mkIf (config.isNormalUser && config.subUidRanges == [ ] && config.subGidRanges == [ ]) {
           autoSubUidGidRange = mkDefault true;
-        })
-      ];
+        })];
 
   };
 
@@ -363,7 +364,7 @@ let
 
       members = mkOption {
         type = with types; listOf (passwdEntry str);
-        default = [];
+        default = [ ];
         description = lib.mdDoc ''
           The user names of the group members, added to the
           `/etc/group` file.
@@ -416,29 +417,36 @@ let
     };
   };
 
-  idsAreUnique = set: idAttr: !(foldr (name: args@{ dup, acc }:
-    let
-      id = builtins.toString (builtins.getAttr idAttr (builtins.getAttr name set));
-      exists = builtins.hasAttr id acc;
-      newAcc = acc // (builtins.listToAttrs [ { name = id; value = true; } ]);
-    in if dup then args else if exists
+  idsAreUnique = set: idAttr: !(foldr
+    (name: args@{ dup, acc }:
+      let
+        id = builtins.toString (builtins.getAttr idAttr (builtins.getAttr name set));
+        exists = builtins.hasAttr id acc;
+        newAcc = acc // (builtins.listToAttrs [{ name = id; value = true; }]);
+      in
+      if dup then args else if exists
       then builtins.trace "Duplicate ${idAttr} ${id}" { dup = true; acc = null; }
       else { dup = false; acc = newAcc; }
-    ) { dup = false; acc = {}; } (builtins.attrNames set)).dup;
+    )
+    { dup = false; acc = { }; }
+    (builtins.attrNames set)).dup;
 
   uidsAreUnique = idsAreUnique (filterAttrs (n: u: u.uid != null) cfg.users) "uid";
   gidsAreUnique = idsAreUnique (filterAttrs (n: g: g.gid != null) cfg.groups) "gid";
 
   spec = pkgs.writeText "users-groups.json" (builtins.toJSON {
     inherit (cfg) mutableUsers;
-    users = mapAttrsToList (_: u:
-      { inherit (u)
-          name uid group description home homeMode createHome isSystemUser
-          password passwordFile hashedPassword
-          autoSubUidGidRange subUidRanges subGidRanges
-          initialPassword initialHashedPassword;
-        shell = utils.toShellPath u.shell;
-      }) cfg.users;
+    users = mapAttrsToList
+      (_: u:
+        {
+          inherit (u)
+            name uid group description home homeMode createHome isSystemUser
+            password passwordFile hashedPassword
+            autoSubUidGidRange subUidRanges subGidRanges
+            initialPassword initialHashedPassword;
+          shell = utils.toShellPath u.shell;
+        })
+      cfg.users;
     groups = attrValues cfg.groups;
   });
 
@@ -446,13 +454,14 @@ let
     let
       shells = mapAttrsToList (_: u: u.shell) cfg.users;
     in
-      filter types.shellPackage.check shells;
+    filter types.shellPackage.check shells;
 
-in {
+in
+{
   imports = [
     (mkAliasOptionModuleMD [ "users" "extraUsers" ] [ "users" "users" ])
     (mkAliasOptionModuleMD [ "users" "extraGroups" ] [ "users" "groups" ])
-    (mkRenamedOptionModule ["security" "initialRootPassword"] ["users" "users" "root" "initialHashedPassword"])
+    (mkRenamedOptionModule [ "security" "initialRootPassword" ] [ "users" "users" "root" "initialHashedPassword" ])
   ];
 
   ###### interface
@@ -492,7 +501,7 @@ in {
     };
 
     users.users = mkOption {
-      default = {};
+      default = { };
       type = with types; attrsOf (submodule userOpts);
       example = {
         alice = {
@@ -501,7 +510,7 @@ in {
           home = "/home/alice";
           createHome = true;
           group = "users";
-          extraGroups = ["wheel"];
+          extraGroups = [ "wheel" ];
           shell = "/bin/sh";
         };
       };
@@ -512,9 +521,10 @@ in {
     };
 
     users.groups = mkOption {
-      default = {};
+      default = { };
       example =
-        { students.gid = 1001;
+        {
+          students.gid = 1001;
           hackers = { };
         };
       type = with types; attrsOf (submodule groupOpts);
@@ -539,155 +549,165 @@ in {
 
   ###### implementation
 
-  config = let
-    cryptSchemeIdPatternGroup = "(${lib.concatStringsSep "|" pkgs.libxcrypt.enabledCryptSchemeIds})";
-  in {
-
-    users.users = {
-      root = {
-        uid = ids.uids.root;
-        description = "System administrator";
-        home = "/root";
-        shell = mkDefault cfg.defaultUserShell;
-        group = "root";
-        initialHashedPassword = mkDefault "!";
-      };
-      nobody = {
-        uid = ids.uids.nobody;
-        isSystemUser = true;
-        description = "Unprivileged account (don't use!)";
-        group = "nogroup";
+  config =
+    let
+      cryptSchemeIdPatternGroup = "(${lib.concatStringsSep "|" pkgs.libxcrypt.enabledCryptSchemeIds})";
+    in
+    {
+
+      users.users = {
+        root = {
+          uid = ids.uids.root;
+          description = "System administrator";
+          home = "/root";
+          shell = mkDefault cfg.defaultUserShell;
+          group = "root";
+          initialHashedPassword = mkDefault "!";
+        };
+        nobody = {
+          uid = ids.uids.nobody;
+          isSystemUser = true;
+          description = "Unprivileged account (don't use!)";
+          group = "nogroup";
+        };
       };
-    };
-
-    users.groups = {
-      root.gid = ids.gids.root;
-      wheel.gid = ids.gids.wheel;
-      disk.gid = ids.gids.disk;
-      kmem.gid = ids.gids.kmem;
-      tty.gid = ids.gids.tty;
-      floppy.gid = ids.gids.floppy;
-      uucp.gid = ids.gids.uucp;
-      lp.gid = ids.gids.lp;
-      cdrom.gid = ids.gids.cdrom;
-      tape.gid = ids.gids.tape;
-      audio.gid = ids.gids.audio;
-      video.gid = ids.gids.video;
-      dialout.gid = ids.gids.dialout;
-      nogroup.gid = ids.gids.nogroup;
-      users.gid = ids.gids.users;
-      nixbld.gid = ids.gids.nixbld;
-      utmp.gid = ids.gids.utmp;
-      adm.gid = ids.gids.adm;
-      input.gid = ids.gids.input;
-      kvm.gid = ids.gids.kvm;
-      render.gid = ids.gids.render;
-      sgx.gid = ids.gids.sgx;
-      shadow.gid = ids.gids.shadow;
-    };
 
-    system.activationScripts.users = {
-      supportsDryActivation = true;
-      text = ''
-        install -m 0700 -d /root
-        install -m 0755 -d /home
-
-        ${pkgs.perl.withPackages (p: [ p.FileSlurp p.JSON ])}/bin/perl \
-        -w ${./update-users-groups.pl} ${spec}
-      '';
-    };
+      users.groups = {
+        root.gid = ids.gids.root;
+        wheel.gid = ids.gids.wheel;
+        disk.gid = ids.gids.disk;
+        kmem.gid = ids.gids.kmem;
+        tty.gid = ids.gids.tty;
+        floppy.gid = ids.gids.floppy;
+        uucp.gid = ids.gids.uucp;
+        lp.gid = ids.gids.lp;
+        cdrom.gid = ids.gids.cdrom;
+        tape.gid = ids.gids.tape;
+        audio.gid = ids.gids.audio;
+        video.gid = ids.gids.video;
+        dialout.gid = ids.gids.dialout;
+        nogroup.gid = ids.gids.nogroup;
+        users.gid = ids.gids.users;
+        nixbld.gid = ids.gids.nixbld;
+        utmp.gid = ids.gids.utmp;
+        adm.gid = ids.gids.adm;
+        input.gid = ids.gids.input;
+        kvm.gid = ids.gids.kvm;
+        render.gid = ids.gids.render;
+        sgx.gid = ids.gids.sgx;
+        shadow.gid = ids.gids.shadow;
+      };
+
+      system.activationScripts.users = {
+        supportsDryActivation = true;
+        text = ''
+          install -m 0700 -d /root
+          install -m 0755 -d /home
+
+          ${pkgs.perl.withPackages (p: [ p.FileSlurp p.JSON ])}/bin/perl \
+          -w ${./update-users-groups.pl} ${spec}
+        '';
+      };
 
-    # Warn about user accounts with deprecated password hashing schemes
-    system.activationScripts.hashes = {
-      deps = [ "users" ];
-      text = ''
-        users=()
-        while IFS=: read -r user hash tail; do
-          if [[ "$hash" = "$"* && ! "$hash" =~ ^\''$${cryptSchemeIdPatternGroup}\$ ]]; then
-            users+=("$user")
+      # Warn about user accounts with deprecated password hashing schemes
+      system.activationScripts.hashes = {
+        deps = [ "users" ];
+        text = ''
+          users=()
+          while IFS=: read -r user hash tail; do
+            if [[ "$hash" = "$"* && ! "$hash" =~ ^\''$${cryptSchemeIdPatternGroup}\$ ]]; then
+              users+=("$user")
+            fi
+          done </etc/shadow
+
+          if (( "''${#users[@]}" )); then
+            echo "
+          WARNING: The following user accounts rely on password hashing algorithms
+          that have been removed. They need to be renewed as soon as possible, as
+          they do prevent their users from logging in."
+            printf ' - %s\n' "''${users[@]}"
           fi
-        done </etc/shadow
-
-        if (( "''${#users[@]}" )); then
-          echo "
-        WARNING: The following user accounts rely on password hashing algorithms
-        that have been removed. They need to be renewed as soon as possible, as
-        they do prevent their users from logging in."
-          printf ' - %s\n' "''${users[@]}"
-        fi
-      '';
-    };
+        '';
+      };
 
-    # for backwards compatibility
-    system.activationScripts.groups = stringAfter [ "users" ] "";
+      # for backwards compatibility
+      system.activationScripts.groups = stringAfter [ "users" ] "";
 
-    # Install all the user shells
-    environment.systemPackages = systemShells;
+      # Install all the user shells
+      environment.systemPackages = systemShells;
 
-    environment.etc = mapAttrs' (_: { packages, name, ... }: {
-      name = "profiles/per-user/${name}";
-      value.source = pkgs.buildEnv {
-        name = "user-environment";
-        paths = packages;
-        inherit (config.environment) pathsToLink extraOutputsToInstall;
-        inherit (config.system.path) ignoreCollisions postBuild;
-      };
-    }) (filterAttrs (_: u: u.packages != []) cfg.users);
+      environment.etc = mapAttrs'
+        (_: { packages, name, ... }: {
+          name = "profiles/per-user/${name}";
+          value.source = pkgs.buildEnv {
+            name = "user-environment";
+            paths = packages;
+            inherit (config.environment) pathsToLink extraOutputsToInstall;
+            inherit (config.system.path) ignoreCollisions postBuild;
+          };
+        })
+        (filterAttrs (_: u: u.packages != [ ]) cfg.users);
 
-    environment.profiles = [
-      "$HOME/.nix-profile"
-      "/etc/profiles/per-user/$USER"
-    ];
+      environment.profiles = [
+        "$HOME/.nix-profile"
+        "/etc/profiles/per-user/$USER"
+      ];
 
-    assertions = [
-      { assertion = !cfg.enforceIdUniqueness || (uidsAreUnique && gidsAreUnique);
-        message = "UIDs and GIDs must be unique!";
-      }
-      { # If mutableUsers is false, to prevent users creating a
-        # configuration that locks them out of the system, ensure that
-        # there is at least one "privileged" account that has a
-        # password or an SSH authorized key. Privileged accounts are
-        # root and users in the wheel group.
-        # The check does not apply when users.disableLoginPossibilityAssertion
-        # The check does not apply when users.mutableUsers
-        assertion = !cfg.mutableUsers -> !cfg.allowNoPasswordLogin ->
-          any id (mapAttrsToList (name: cfg:
-            (name == "root"
-             || cfg.group == "wheel"
-             || elem "wheel" cfg.extraGroups)
-            &&
-            (allowsLogin cfg.hashedPassword
-             || cfg.password != null
-             || cfg.passwordFile != null
-             || cfg.openssh.authorizedKeys.keys != []
-             || cfg.openssh.authorizedKeys.keyFiles != [])
-          ) cfg.users ++ [
-            config.security.googleOsLogin.enable
-          ]);
-        message = ''
-          Neither the root account nor any wheel user has a password or SSH authorized key.
-          You must set one to prevent being locked out of your system.
-          If you really want to be locked out of your system, set users.allowNoPasswordLogin = true;
-          However you are most probably better off by setting users.mutableUsers = true; and
-          manually running passwd root to set the root password.
-          '';
-      }
-    ] ++ flatten (flip mapAttrsToList cfg.users (name: user:
-      [
+      assertions = [
+        {
+          assertion = !cfg.enforceIdUniqueness || (uidsAreUnique && gidsAreUnique);
+          message = "UIDs and GIDs must be unique!";
+        }
         {
-        assertion = (user.hashedPassword != null)
-        -> (builtins.match ".*:.*" user.hashedPassword == null);
-        message = ''
-            The password hash of user "${user.name}" contains a ":" character.
-            This is invalid and would break the login system because the fields
-            of /etc/shadow (file where hashes are stored) are colon-separated.
-            Please check the value of option `users.users."${user.name}".hashedPassword`.'';
+          # If mutableUsers is false, to prevent users creating a
+          # configuration that locks them out of the system, ensure that
+          # there is at least one "privileged" account that has a
+          # password or an SSH authorized key. Privileged accounts are
+          # root and users in the wheel group.
+          # The check does not apply when users.disableLoginPossibilityAssertion
+          # The check does not apply when users.mutableUsers
+          assertion = !cfg.mutableUsers -> !cfg.allowNoPasswordLogin ->
+            any id (mapAttrsToList
+              (name: cfg:
+                (name == "root"
+                  || cfg.group == "wheel"
+                  || elem "wheel" cfg.extraGroups)
+                &&
+                (allowsLogin cfg.hashedPassword
+                  || cfg.password != null
+                  || cfg.passwordFile != null
+                  || cfg.openssh.authorizedKeys.keys != [ ]
+                  || cfg.openssh.authorizedKeys.keyFiles != [ ])
+              )
+              cfg.users ++ [
+              config.security.googleOsLogin.enable
+            ]);
+          message = ''
+            Neither the root account nor any wheel user has a password or SSH authorized key.
+            You must set one to prevent being locked out of your system.
+            If you really want to be locked out of your system, set users.allowNoPasswordLogin = true;
+            However you are most probably better off by setting users.mutableUsers = true; and
+            manually running passwd root to set the root password.
+          '';
+        }
+      ] ++ flatten (flip mapAttrsToList cfg.users (name: user:
+        [
+          {
+            assertion = (user.hashedPassword != null)
+              -> (builtins.match ".*:.*" user.hashedPassword == null);
+            message = ''
+              The password hash of user "${user.name}" contains a ":" character.
+              This is invalid and would break the login system because the fields
+              of /etc/shadow (file where hashes are stored) are colon-separated.
+              Please check the value of option `users.users."${user.name}".hashedPassword`.'';
           }
           {
-            assertion = let
-              xor = a: b: a && !b || b && !a;
-              isEffectivelySystemUser = user.isSystemUser || (user.uid != null && user.uid < 1000);
-            in xor isEffectivelySystemUser user.isNormalUser;
+            assertion =
+              let
+                xor = a: b: a && !b || b && !a;
+                isEffectivelySystemUser = user.isSystemUser || (user.uid != null && user.uid < 1000);
+              in
+              xor isEffectivelySystemUser user.isNormalUser;
             message = ''
               Exactly one of users.users.${user.name}.isSystemUser and users.users.${user.name}.isNormalUser must be set.
             '';
@@ -702,7 +722,8 @@ in {
               users.groups.${user.name} = {};
             '';
           }
-        ] ++ (map (shell: {
+        ] ++ (map
+          (shell: {
             assertion = (user.shell == pkgs.${shell}) -> (config.programs.${shell}.enable == true);
             message = ''
               users.users.${user.name}.shell is set to ${shell}, but
@@ -716,45 +737,46 @@ in {
           "xonsh"
           "zsh"
         ])
-    ));
-
-    warnings =
-      builtins.filter (x: x != null) (
-        flip mapAttrsToList cfg.users (_: user:
-        # This regex matches a subset of the Modular Crypto Format (MCF)[1]
-        # informal standard. Since this depends largely on the OS or the
-        # specific implementation of crypt(3) we only support the (sane)
-        # schemes implemented by glibc and BSDs. In particular the original
-        # DES hash is excluded since, having no structure, it would validate
-        # common mistakes like typing the plaintext password.
-        #
-        # [1]: https://en.wikipedia.org/wiki/Crypt_(C)
-        let
-          sep = "\\$";
-          base64 = "[a-zA-Z0-9./]+";
-          id = cryptSchemeIdPatternGroup;
-          value = "[a-zA-Z0-9/+.-]+";
-          options = "${id}(=${value})?(,${id}=${value})*";
-          scheme  = "${id}(${sep}${options})?";
-          content = "${base64}${sep}${base64}(${sep}${base64})?";
-          mcf = "^${sep}${scheme}${sep}${content}$";
-        in
-        if (allowsLogin user.hashedPassword
-            && user.hashedPassword != ""  # login without password
-            && builtins.match mcf user.hashedPassword == null)
-        then ''
-          The password hash of user "${user.name}" may be invalid. You must set a
-          valid hash or the user will be locked out of their account. Please
-          check the value of option `users.users."${user.name}".hashedPassword`.''
-        else null
       ));
 
-    systemd.tmpfiles.rules = lib.concatLists (lib.mapAttrsToList
-      (_: user:
-        lib.optionals user.createHome [
-          "d ${lib.escapeShellArg user.home} ${user.homeMode} ${user.name} ${user.group}"
-        ])
-      config.users.users);
-  };
+      warnings =
+        builtins.filter (x: x != null) (
+          flip mapAttrsToList cfg.users (_: user:
+            # This regex matches a subset of the Modular Crypto Format (MCF)[1]
+            # informal standard. Since this depends largely on the OS or the
+            # specific implementation of crypt(3) we only support the (sane)
+            # schemes implemented by glibc and BSDs. In particular the original
+            # DES hash is excluded since, having no structure, it would validate
+            # common mistakes like typing the plaintext password.
+            #
+            # [1]: https://en.wikipedia.org/wiki/Crypt_(C)
+            let
+              sep = "\\$";
+              base64 = "[a-zA-Z0-9./]+";
+              id = cryptSchemeIdPatternGroup;
+              value = "[a-zA-Z0-9/+.-]+";
+              options = "${id}(=${value})?(,${id}=${value})*";
+              scheme = "${id}(${sep}${options})?";
+              content = "${base64}${sep}${base64}(${sep}${base64})?";
+              mcf = "^${sep}${scheme}${sep}${content}$";
+            in
+            if (allowsLogin user.hashedPassword
+              && user.hashedPassword != ""  # login without password
+              && builtins.match mcf user.hashedPassword == null)
+            then ''
+              The password hash of user "${user.name}" may be invalid. You must set a
+              valid hash or the user will be locked out of their account. Please
+              check the value of option `users.users."${user.name}".hashedPassword`.''
+            else null
+          )
+        );
+
+      systemd.tmpfiles.rules = lib.concatLists (lib.mapAttrsToList
+        (_: user:
+          lib.optionals user.createHome [
+            "d ${lib.escapeShellArg user.home} ${user.homeMode} ${user.name} ${user.group}"
+          ])
+        config.users.users);
+    };
 
 }
