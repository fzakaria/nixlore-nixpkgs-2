From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ml-collections: use `postPatch` instead of `patchPhase`
Date: Tue, 14 Sep 2021 08:08:52 +0000
Message-ID: <137768.patch.c944c6a3707c@nixpkgs.nixlore.dev>
In-Reply-To: <137768@nixpkgs.nixlore.dev>
References: <137768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137768/commits/c944c6a3707ce49a132bbc5557aea04868618da3
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/ml-collections/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ml-collections/default.nix b/pkgs/development/python-modules/ml-collections/default.nix
index 7fd937e6fce9..ffa3a6ade32e 100644
--- a/pkgs/development/python-modules/ml-collections/default.nix
+++ b/pkgs/development/python-modules/ml-collections/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   # The pypi source archive does not include requirements.txt or
   # requirements-test.txt. See https://github.com/google/ml_collections/issues/7.
-  patchPhase = ''
+  postPatch = ''
     cp ${requirements} requirements.txt
     cp ${requirements-test} requirements-test.txt
   '';
