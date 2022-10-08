From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: add macOS builds and unify beta
Date: Sat, 08 Oct 2022 10:03:00 +0000
Message-ID: <195037.c1272282786@nixpkgs.nixlore.dev>
In-Reply-To: <195037@nixpkgs.nixlore.dev>
References: <195037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195037#issuecomment-1272282786
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
error: anonymous function at [*]pkgs/applications/misc/1password-gui/default.nix:1:1 called with unexpected argument 'polkitPolicyOwners'
at [*]/lib/customisation.nix:69:16:

68|     let
69|       result = f origArgs;
                |                ^
```

Didn't evaluate on my machine, had to add `polkitPolicyOwners` to `default.nix` and pass it through to `linux.nix`. 

```diff
diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
index f6607d7d932..6b00d524682 100644
--- a/pkgs/applications/misc/1password-gui/default.nix
+++ b/pkgs/applications/misc/1password-gui/default.nix
@@ -2,7 +2,12 @@
 , callPackage
 , channel ? "stable"
 , fetchurl
-, lib }:
+, lib
+
+# The 1Password polkit file requires a list of users for whom polkit
+# integrations should be enabled. This should be a list of strings that
+# correspond to usernames.
+, polkitPolicyOwners ? [] }:

 let

@@ -63,4 +68,4 @@ let

 in if stdenv.isDarwin
 then callPackage ./darwin.nix { inherit pname version src meta; }
-else callPackage ./linux.nix { inherit pname version src meta; }
+else callPackage ./linux.nix { inherit pname version src meta polkitPolicyOwners; }
diff --git a/pkgs/applications/misc/1password-gui/linux.nix b/pkgs/applications/misc/1password-gui/linux.nix
index 06a10dd973d..026597c513c 100644
--- a/pkgs/applications/misc/1password-gui/linux.nix
+++ b/pkgs/applications/misc/1password-gui/linux.nix
@@ -36,11 +36,7 @@
 , systemd
 , udev
 , xdg-utils
-
-  # The 1Password polkit file requires a list of users for whom polkit
-  # integrations should be enabled. This should be a list of strings that
-  # correspond to usernames.
-, polkitPolicyOwners ? []
+, polkitPolicyOwners
 }:
 let
   # Convert the polkitPolicyOwners variable to a polkit-compatible string for the polkit file.
```

or do I miss something?
