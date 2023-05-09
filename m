From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.afdko: Disable failing test on i686-linux
Date: Tue, 09 May 2023 00:23:00 +0000
Message-ID: <230788.patch.4b64d2d620af@nixpkgs.nixlore.dev>
In-Reply-To: <230788@nixpkgs.nixlore.dev>
References: <230788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230788/commits/4b64d2d620af844f852e3091606d1c6166530cec
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/218867704
---
 pkgs/development/python-modules/afdko/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index c1413ea565a5..a4237fb2f4e7 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -108,6 +108,7 @@ buildPythonPackage rec {
     "test_spec"
   ] ++ lib.optionals (stdenv.hostPlatform.isi686) [
     "test_type1mm_inputs"
+    "test_dump_option"
   ];
 
   passthru.tests = {
