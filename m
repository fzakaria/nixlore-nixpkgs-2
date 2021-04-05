From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] google-compute-engine: fix incorrect usage of buildPythonApplication
Date: Mon, 05 Apr 2021 10:59:07 +0000
Message-ID: <118585.patch.7244c2062155@nixpkgs.nixlore.dev>
In-Reply-To: <118585@nixpkgs.nixlore.dev>
References: <118585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118585/commits/7244c2062155bb8d2fb9eb4a9e09dd3909a1332d
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/google-compute-engine/default.nix  | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
index be62ace4797b..0606bef08d1c 100644
--- a/pkgs/tools/virtualization/google-compute-engine/default.nix
+++ b/pkgs/tools/virtualization/google-compute-engine/default.nix
@@ -1,6 +1,6 @@
 { lib
 , fetchFromGitHub
-, buildPythonApplication
+, buildPythonPackage
 , bash
 , bashInteractive
 , systemd
@@ -10,7 +10,7 @@
 , distro
 }:
 
-buildPythonApplication rec {
+buildPythonPackage rec {
   pname = "google-compute-engine";
   version = "20190124";
   namePrefix = "";
@@ -25,7 +25,6 @@ buildPythonApplication rec {
   buildInputs = [ bash ];
   propagatedBuildInputs = [ boto setuptools distro ];
 
-
   postPatch = ''
     for file in $(find google_compute_engine -type f); do
       substituteInPlace "$file" \
@@ -53,7 +52,11 @@ buildPythonApplication rec {
     patchShebangs $out/bin/*
   '';
 
-  doCheck = false;
+  checkPhase = ''
+    # this package has its own test suite, but they assume the ability to
+    # access resources like /sys/class/net causing them to fail in the sandbox
+    python -c 'import google_compute_engine'
+  '';
 
   meta = with lib; {
     description = "Google Compute Engine tools and services";
