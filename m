From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3.pkgs.coqui-trainer: 0.0.11 -> 0.0.12
Date: Mon, 27 Jun 2022 21:19:11 +0000
Message-ID: <179381.patch.31c7cd728f7a@nixpkgs.nixlore.dev>
In-Reply-To: <179381@nixpkgs.nixlore.dev>
References: <179381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179381/commits/31c7cd728f7a2f601d490a0140e094f6afb909d6
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coqui-trainer/default.nix      | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/coqui-trainer/default.nix b/pkgs/development/python-modules/coqui-trainer/default.nix
index a653370ad838..b7b08325e0b4 100644
--- a/pkgs/development/python-modules/coqui-trainer/default.nix
+++ b/pkgs/development/python-modules/coqui-trainer/default.nix
@@ -7,6 +7,8 @@
 , coqpit
 , fsspec
 , pytorch-bin
+, tensorboardx
+, protobuf
 
 , pytestCheckHook
 , soundfile
@@ -15,7 +17,7 @@
 
 let
   pname = "coqui-trainer";
-  version = "0.0.11";
+  version = "0.0.12";
 in
 buildPythonPackage {
   inherit pname version;
@@ -25,21 +27,16 @@ buildPythonPackage {
     owner = "coqui-ai";
     repo = "Trainer";
     rev = "v${version}";
-    hash = "sha256-ujuQ9l6NOpDb2TdQbRcOM+j91RfbE8wCL9C0PID8g8Q=";
+    hash = "sha256-MSB3XbQALEKQi6Jtr/d2K8cIqyZryebYEcewGG48HV0=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/coqui-ai/Trainer/commit/07b447abf3290c8f2e5e723687b8a480b7382265.patch";
-      sha256 = "0v1hl784d9rghkblcfwgzp0gg9d6r5r0yv2kapzdz2qymiajy7y2";
-    })
-  ];
-
   propagatedBuildInputs = [
     coqpit
     fsspec
     pytorch-bin
     soundfile
+    tensorboardx
+    protobuf
   ];
 
   # only one test and that requires training data from the internet
