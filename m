From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openssh: add patch from debian to display ssh-keygen command when hostkey changed
Date: Thu, 18 Nov 2021 23:58:26 +0000
Message-ID: <146562.patch.b46af4a820ca@nixpkgs.nixlore.dev>
In-Reply-To: <146562@nixpkgs.nixlore.dev>
References: <146562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146562/commits/b46af4a820ca3eb8b4c412353d72c0aa89d5cac9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index fefa80b9c4f6..dc9273e5d6fb 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -36,6 +36,12 @@ stdenv.mkDerivation rec {
 
     # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
     ./dont_create_privsep_path.patch
+
+    # display ssh-keygen command to remove offending entry from known-host when ssh host key changed
+    (fetchpatch {
+      url = "https://salsa.debian.org/ssh-team/openssh/-/raw/debian/1%258.7p1-2/debian/patches/mention-ssh-keygen-on-keychange.patch";
+      sha256 = "sha256-K2IPgh2cGmZU3+bXFHgueBTw2SFtUFrdWKv7MJ5+ltc=";
+    })
   ] ++ extraPatches;
 
   postPatch =
