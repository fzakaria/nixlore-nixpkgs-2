From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libcamera: add bashNonInteractive for the libcamerify shebang
Date: Sun, 13 Dec 2026 20:17:10 +0000
Message-ID: <601995.patch.4a430906293a@nixpkgs.nixlore.dev>
In-Reply-To: <601995@nixpkgs.nixlore.dev>
References: <601995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601995/commits/4a430906293a6bdd537c1e92661be8b0b54d90fc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcamera/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
index e5cb4edf534c..6055e3f45e5f 100644
--- a/pkgs/by-name/li/libcamera/package.nix
+++ b/pkgs/by-name/li/libcamera/package.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  bashNonInteractive,
   fetchFromGitLab,
   testers,
   nix-update-script,
@@ -77,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   buildInputs = [
+    bashNonInteractive # Shebang of bin/libcamerify
     # IPA and signing
     openssl
 
