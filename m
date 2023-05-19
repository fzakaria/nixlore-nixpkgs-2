From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Case-sensitive SSH settings in NixOS unstable can create misleading sshd config
Date: Fri, 19 May 2023 00:44:56 +0000
Message-ID: <232386.c1553856077@nixpkgs.nixlore.dev>
In-Reply-To: <232386@nixpkgs.nixlore.dev>
References: <232386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232386#issuecomment-1553856077
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the detailed explanation. You are actually not the first to tumble on this and I heard about similar cases which means something should be done.
To put things in context, my initial PR adding freeform settings aimed at increasing security by making it easier to share a future/potential "hardened ssh nix profile" I missed when switching some ansible ssh hardening script to a nixos configuration.
It apparently resulted in the opposite because of my ignorance about sshd:
1. I changed the case because to be the same `man sshd_config` as I thought it made setting discovery easier. It had not crossed my mind that people would make a mistake in updating the config,
2. nixpkgs runs the `ssh -t ` validation step of the config so I thought wrong configs would be caught.

After going to #openssh and a few tests, I usually try to avoid blaming others but I am disappointed in the ssh validation command. The whole ssh configuration in fact is awkward with some options that can be repeated across lines or inlines, some not, some separated by a space, some by commas. And the most crucial point is that there is no way (to my knowledge) to run a strict validation steps that fails when options are ignored (because set multiple times for instance).
So IMHO this is really an upstream issue where they should validate the config better but because I dont wanna patch openssh (or rather I dont have the time), I think the best "fix" is to standardize the case as openssh doesn't care either.

I've just written this which might do the trick (EDIT: no it doesn't since it just serializes them instead of using the module conflict system) .  https://github.com/NixOS/nixpkgs/pull/231467
```
commit faa91bc4122a9eff4ddbb07c29aa2b88a71bc49f
Author: Matthieu Coudron <mcoudron@hotmail.com>
Date:   Fri May 19 02:27:27 2023 +0200

    attempt to fix sshd issues

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 910b9c5e56c..7d7dc54773c 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -22,12 +22,16 @@ let
         # else if isList     v then concatStringsSep "," v
         else throw "unsupported type ${typeOf v}: ${(lib.generators.toPretty {}) v}";
 
-  # dont use the "=" operator
+  mkLowerCaseKeyValue = {
+    mkValueString ? mkValueStringDefault {}
+  }: sep: k: v:
+    "${lib.strings.escape [sep] (lib.strings.toLower k)}${sep}${mkValueString v}";
+
   settingsFormat = (pkgs.formats.keyValue {
       listsAsDuplicateKeys = true;
-      mkKeyValue = lib.generators.mkKeyValueDefault {
-      mkValueString = mkValueStringSshd;
-    } " ";});
+      mkKeyValue = mkLowerCaseKeyValue {
+        mkValueString = mkValueStringSshd;
+      } " ";});
 
   configFile = settingsFormat.generate "config" cfg.settings;
   sshconf = pkgs.runCommand "sshd.conf-validated" { nativeBuildInputs = [ validationPackage ]; } ''
   ```
   https://github.com/NixOS/nixpkgs/pull/231467
