From: "Adieu" <adieu@adieu.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSUserEnvBubblewrap: add etcdFiles argument
Date: Mon, 23 May 2022 02:58:45 +0000
Message-ID: <174068.patch.b0510a50841e@nixpkgs.nixlore.dev>
In-Reply-To: <174068@nixpkgs.nixlore.dev>
References: <174068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174068/commits/b0510a50841e4f114dfa8ce0a44ae1f6839fdd87
X-GitHub-Login: adieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-fhs-userenv-bubblewrap/default.nix  | 89 +++++++++----------
 1 file changed, 44 insertions(+), 45 deletions(-)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
index e44519a04046..b19e51a581d8 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
@@ -16,6 +16,47 @@ args @ {
 , unshareUts ? true
 , unshareCgroup ? true
 , dieWithParent ? true
+, etcFiles ? [
+    # NixOS Compatibility
+    "static"
+    "nix" # mainly for nixUnstable users, but also for access to nix/netrc
+    # Shells
+    "bashrc"
+    "zshenv"
+    "zshrc"
+    "zinputrc"
+    "zprofile"
+    # Users, Groups, NSS
+    "passwd"
+    "group"
+    "shadow"
+    "hosts"
+    "resolv.conf"
+    "nsswitch.conf"
+    # User profiles
+    "profiles"
+    # Sudo & Su
+    "login.defs"
+    "sudoers"
+    "sudoers.d"
+    # Time
+    "localtime"
+    "zoneinfo"
+    # Other Core Stuff
+    "machine-id"
+    "os-release"
+    # PAM
+    "pam.d"
+    # Fonts
+    "fonts"
+    # ALSA
+    "alsa"
+    "asound.conf"
+    # SSL
+    "ssl/certs"
+    "ca-certificates"
+    "pki"
+  ]
 , ...
 }:
 
@@ -25,53 +66,11 @@ let
 
   env = buildFHSEnv (removeAttrs args [
     "runScript" "extraInstallCommands" "meta" "passthru" "extraBwrapArgs" "dieWithParent"
-    "unshareUser" "unshareCgroup" "unshareUts" "unshareNet" "unsharePid" "unshareIpc"
+    "unshareUser" "unshareCgroup" "unshareUts" "unshareNet" "unsharePid" "unshareIpc" "etcFiles"
   ]);
 
-  etcBindFlags = let
-    files = [
-      # NixOS Compatibility
-      "static"
-      "nix" # mainly for nixUnstable users, but also for access to nix/netrc
-      # Shells
-      "bashrc"
-      "zshenv"
-      "zshrc"
-      "zinputrc"
-      "zprofile"
-      # Users, Groups, NSS
-      "passwd"
-      "group"
-      "shadow"
-      "hosts"
-      "resolv.conf"
-      "nsswitch.conf"
-      # User profiles
-      "profiles"
-      # Sudo & Su
-      "login.defs"
-      "sudoers"
-      "sudoers.d"
-      # Time
-      "localtime"
-      "zoneinfo"
-      # Other Core Stuff
-      "machine-id"
-      "os-release"
-      # PAM
-      "pam.d"
-      # Fonts
-      "fonts"
-      # ALSA
-      "alsa"
-      "asound.conf"
-      # SSL
-      "ssl/certs"
-      "ca-certificates"
-      "pki"
-    ];
-  in concatStringsSep "\n  "
-  (map (file: "--ro-bind-try $(${coreutils}/bin/readlink -f /etc/${file}) /etc/${file}") files);
+  etcBindFlags = concatStringsSep "\n  "
+  (map (file: "--ro-bind-try $(${coreutils}/bin/readlink -f /etc/${file}) /etc/${file}") etcFiles);
 
   # Create this on the fly instead of linking from /nix
   # The container might have to modify it and re-run ldconfig if there are
