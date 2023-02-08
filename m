From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.soundfile: Fix build on darwin
Date: Wed, 08 Feb 2023 03:38:46 +0000
Message-ID: <215240.patch.f02673a6d7ef@nixpkgs.nixlore.dev>
In-Reply-To: <215240@nixpkgs.nixlore.dev>
References: <215240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215240/commits/f02673a6d7efda7dba8009a65532ce791eaabe0f
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/soundfile/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/soundfile/default.nix b/pkgs/development/python-modules/soundfile/default.nix
index 5847dc2a63f9..3be34332db50 100644
--- a/pkgs/development/python-modules/soundfile/default.nix
+++ b/pkgs/development/python-modules/soundfile/default.nix
@@ -21,6 +21,14 @@ buildPythonPackage rec {
     sha256 = "sha256-kxc4ock+hoTC0+HVFKxjRAzoJ+x4PqCi0+RzDj3FjBg=";
   };
 
+  patches = [
+    # Fix arch detection on darwin, https://github.com/bastibe/python-soundfile/pull/365
+    (fetchpatch {
+      url = "https://github.com/bastibe/python-soundfile/commit/0bf248c72aee4781b2b8aafad46b5f51488be2c4.patch";
+      sha256 = "sha256-dPY8buf9rF3aB6ZkNDDV1rl1UuARFmSix9uY0MBRZ40=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace soundfile.py --replace "_find_library('sndfile')" "'${libsndfile.out}/lib/libsndfile${stdenv.hostPlatform.extensions.sharedLibrary}'"
   '';
