From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] python3Packages.sphinx: fails to build on staging
Date: Sat, 27 Nov 2021 01:31:21 +0000
Message-ID: <147547.c980482349@nixpkgs.nixlore.dev>
In-Reply-To: <147547@nixpkgs.nixlore.dev>
References: <147547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147547#issuecomment-980482349
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Effectively reverting the rename patch seems to fix the test:
```diff
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -36,13 +36,7 @@ buildPythonPackage rec {
     owner = "sphinx-doc";
     repo = pname;
     rev = "v${version}";
-    sha256 = "129x3kljxq7sbg5cc12z3cmjsili6l3qrsxllkx97id1a85f7zmj";
-    extraPostFetch = ''
-      cd $out
-      mv tests/roots/test-images/testimäge.png \
-        tests/roots/test-images/testimæge.png
-      patch -p1 < ${./0001-test-images-Use-normalization-equivalent-character.patch}
-    '';
+    sha256 = "sha256-3YRn+qKMxo8eth8MF+snehY3sji0pR0rl8xH3FexaMQ=";
   };

   propagatedBuildInputs = [
```
