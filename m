From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: propagate important meta attrs to FHSEnv wrapper
Date: Sat, 23 Oct 2021 04:20:54 +0000
Message-ID: <142636.patch.3c07a4fe8e5e@nixpkgs.nixlore.dev>
In-Reply-To: <142636@nixpkgs.nixlore.dev>
References: <142636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142636/commits/3c07a4fe8e5ea3bcbeddfc9502ac2d9acfa59992
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/pull/81107

(cherry picked from commit 1fc860b9ede1dfa95a7eefdc34e890e822006d4f)
---
 pkgs/applications/misc/lutris/fhsenv.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/misc/lutris/fhsenv.nix b/pkgs/applications/misc/lutris/fhsenv.nix
index c7238fb01551..6611cc3ad6c7 100644
--- a/pkgs/applications/misc/lutris/fhsenv.nix
+++ b/pkgs/applications/misc/lutris/fhsenv.nix
@@ -117,4 +117,16 @@ in buildFHSUserEnv {
     ln -sf ${lutris-unwrapped}/share/applications $out/share
     ln -sf ${lutris-unwrapped}/share/icons $out/share
   '';
+
+  meta = {
+    inherit (lutris-unwrapped.meta)
+      homepage
+      description
+      platforms
+      license
+      maintainers
+      broken;
+
+    mainProgram = "lutris";
+  };
 }
