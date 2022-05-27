From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] TMP
Date: Fri, 27 May 2022 19:18:27 +0000
Message-ID: <174995.patch.eb41b9415301@nixpkgs.nixlore.dev>
In-Reply-To: <174995@nixpkgs.nixlore.dev>
References: <174995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174995/commits/eb41b9415301bc9363777e0f8683800045e2dc76
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index 49fdaa6c8a94..cdee3b44bc75 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -25,9 +25,9 @@ buildPythonPackage rec {
     sha256 = "sha256-Vkau8Nk2ssdhoQOT8DhO5rXH/guz5c1xCxcTTKHZnP8=";
   };
 
-  postPatch = ''
-    substituteInPlace tests/test_completion/test_completion.py \
-      --replace '"/bin/bash"' '"'"$SHELL"'"'
+  postPatch = lib.optionalString ''
+    #substituteInPlace tests/test_completion/test_completion.py \
+    #  --replace '"/bin/bash"' '"'"$SHELL"'"'
   '';
 
   nativeBuildInputs = [
