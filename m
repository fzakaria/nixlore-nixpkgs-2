From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python3.pkgs.mutagen: add build dependencies
Date: Tue, 01 Aug 2023 09:34:28 +0000
Message-ID: <246529.patch.936a3084536c@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/936a3084536ca3545642d45b5e7b796d674a8f81
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mutagen/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/mutagen/default.nix b/pkgs/development/python-modules/mutagen/default.nix
index 705c3583a8c9..aadd076370d2 100644
--- a/pkgs/development/python-modules/mutagen/default.nix
+++ b/pkgs/development/python-modules/mutagen/default.nix
@@ -3,6 +3,8 @@
 , pythonOlder
 , fetchPypi
 , fetchpatch
+, setuptools
+, wheel
 
 # docs
 , python
@@ -29,8 +31,10 @@ buildPythonPackage rec {
   outputs = [ "out" "doc" ];
 
   nativeBuildInputs = [
+    setuptools
     sphinx
     sphinx-rtd-theme
+    wheel
   ];
 
   patches = [
