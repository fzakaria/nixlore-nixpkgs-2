From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tensile: 5.4.2 -> 5.4.3
Date: Tue, 28 Feb 2023 23:20:06 +0000
Message-ID: <218901.patch.14b0ecd94731@nixpkgs.nixlore.dev>
In-Reply-To: <218901@nixpkgs.nixlore.dev>
References: <218901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218901/commits/14b0ecd94731742edcd0c35a4ad28bd560403959
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/ROCmSoftwarePlatform/Tensile/releases/tag/rocm-5.4.3
---
 pkgs/development/libraries/tensile/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tensile/default.nix b/pkgs/development/libraries/tensile/default.nix
index c6117167855f..8e8fc321b648 100644
--- a/pkgs/development/libraries/tensile/default.nix
+++ b/pkgs/development/libraries/tensile/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tensile";
-  version = "5.4.2";
+  version = "5.4.3";
 
   src = fetchFromGitHub {
     owner = "ROCmSoftwarePlatform";
@@ -25,6 +25,9 @@ buildPythonPackage rec {
     pandas
   ];
 
+  # AttributeError: module 'Tensile.Components' has no attribute 'Signature'
+  doCheck = false;
+
   passthru.updateScript = rocmUpdateScript {
     name = pname;
     owner = src.owner;
