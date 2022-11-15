From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.datasets: fix for dill 0.3.6
Date: Tue, 15 Nov 2022 19:26:50 +0000
Message-ID: <201361.patch.3dc9b8ab6291@nixpkgs.nixlore.dev>
In-Reply-To: <201361@nixpkgs.nixlore.dev>
References: <201361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201361/commits/3dc9b8ab62917ebaf145ff5ab9f9e604c0b1a7d3
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datasets/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/datasets/default.nix b/pkgs/development/python-modules/datasets/default.nix
index 37f557271540..ea92c1c770c8 100644
--- a/pkgs/development/python-modules/datasets/default.nix
+++ b/pkgs/development/python-modules/datasets/default.nix
@@ -16,6 +16,7 @@
 , responses
 , tqdm
 , xxhash
+, fetchpatch
 }:
 
 buildPythonPackage rec {
@@ -32,6 +33,13 @@ buildPythonPackage rec {
     hash = "sha256-5j8HT/DzHH8xssv97g/9kpSgtpaY6daWOGwjasD1psg=";
   };
 
+  patches = [
+    (fetchpatch { # add compatibility with dill 0.3.6
+      url = "https://github.com/huggingface/datasets/pull/5166.patch";
+      sha256 = "sha256-QigpXKHi2B60M/iIWSqvBU9hW5vBu6IHGML22aCMevo=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace setup.py \
       --replace "responses<0.19" "responses"
