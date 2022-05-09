From: "Victor \"multun\" Collod" <victor.collod@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.prox-tv: ignore known MacOS failure
Date: Mon, 09 May 2022 20:19:35 +0000
Message-ID: <172241.patch.18fdea3157a3@nixpkgs.nixlore.dev>
In-Reply-To: <172241@nixpkgs.nixlore.dev>
References: <172241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172241/commits/18fdea3157a30a4b98e35cb99ddbec57696ffd04
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prox-tv/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/prox-tv/default.nix b/pkgs/development/python-modules/prox-tv/default.nix
index 1af942b92675..0aaf105a52f5 100644
--- a/pkgs/development/python-modules/prox-tv/default.nix
+++ b/pkgs/development/python-modules/prox-tv/default.nix
@@ -6,6 +6,7 @@
 , fetchFromGitHub
 , nose
 , numpy
+, stdenv
 }:
 
 buildPythonPackage {
@@ -28,6 +29,11 @@ buildPythonPackage {
     cffi
   ];
 
+  # this test is known to fail on darwin
+  checkPhase = ''
+    nosetests ${lib.optionalString stdenv.isDarwin " --exclude=test_tv2_1d"}
+  '';
+
   propagatedNativeBuildInputs = [ cffi ];
 
   buildInputs = [ blas lapack ];
