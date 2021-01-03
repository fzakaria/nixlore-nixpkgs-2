From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.adblock: init at 0.4.0
Date: Sun, 03 Jan 2021 22:13:50 +0000
Message-ID: <108271.c753683550@nixpkgs.nixlore.dev>
In-Reply-To: <108271@nixpkgs.nixlore.dev>
References: <108271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108271#issuecomment-753683550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin patch

```diff
diff --git a/pkgs/development/python-modules/adblock/default.nix b/pkgs/development/python-modules/adblock/default.nix
index 0414ea10cba..de6d72a61ec 100644
--- a/pkgs/development/python-modules/adblock/default.nix
+++ b/pkgs/development/python-modules/adblock/default.nix
@@ -1,4 +1,6 @@
-{ rustPlatform
+{ stdenv
+, lib
+, rustPlatform
 , fetchFromGitHub
 , pipInstallHook
 , pythonImportsCheckHook
@@ -7,7 +9,8 @@
 , openssl
 , publicsuffix-list
 , isPy27
-, lib
+, CoreFoundation
+, Security
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -22,12 +25,15 @@ rustPlatform.buildRustPackage rec {
     rev = version;
     sha256 = "10d6ks2fyzbizq3kb69q478idj0h86k6ygjb6wl3zq3mf65ma4zg";
   };
+  format = "pyproject";
 
   cargoSha256 = "0di05j942rrm2crpdpp9czhh65fmidyrvdp2n3pipgnagy7nchc0";
 
-  format = "pyproject";
   nativeBuildInputs = [ pipInstallHook maturin pkg-config pythonImportsCheckHook ];
-  buildInputs = [ openssl ];
+
+  buildInputs = [ openssl ]
+    ++ lib.optionals stdenv.isDarwin [ CoreFoundation Security ];
+
   PSL_PATH = "${publicsuffix-list}/share/publicsuffix/public_suffix_list.dat";
 
   buildPhase = ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea7e7853a72..105cb721a88 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -167,7 +167,9 @@ in {
 
   adb-shell = callPackage ../development/python-modules/adb-shell { };
 
-  adblock = callPackage ../development/python-modules/adblock { };
+  adblock = callPackage ../development/python-modules/adblock {
+    inherit (pkgs.darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
 
   addic7ed-cli = callPackage ../development/python-modules/addic7ed-cli { };
 
```
