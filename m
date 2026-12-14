From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.cable_modem_monitor: 3.14.1 -> 3.14.15
Date: Mon, 14 Dec 2026 01:13:35 +0000
Message-ID: <602148.patch.6f7acf0e59d2@nixpkgs.nixlore.dev>
In-Reply-To: <602148@nixpkgs.nixlore.dev>
References: <602148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602148/commits/6f7acf0e59d2d801e9f4d2a08aab4354fad55bbc
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/cable_modem_monitor/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/cable_modem_monitor/package.nix b/pkgs/servers/home-assistant/custom-components/cable_modem_monitor/package.nix
index a54689c735ec..22a8d6bc408b 100644
--- a/pkgs/servers/home-assistant/custom-components/cable_modem_monitor/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/cable_modem_monitor/package.nix
@@ -7,6 +7,7 @@
   fetchFromGitHub,
   gitMinimal,
   hatchling,
+  icmplib,
   lib,
   pydantic,
   pytestCheckHook,
@@ -17,12 +18,12 @@
   requests,
 }:
 let
-  version = "3.14.1";
+  version = "3.14.15";
   src = fetchFromGitHub {
     owner = "solentlabs";
     repo = "cable_modem_monitor";
     tag = "v${version}";
-    hash = "sha256-ihMFTOsYAUyYusvHFo7SjLEXdOQHK1yVN08doUov3f4=";
+    hash = "sha256-CfBXDd0iv7FXiZYN+42+S9FBtkhwhOslYYl/18ZCbc0=";
     fetchLFS = true;
   };
 
@@ -37,9 +38,10 @@ let
 
     dependencies = [
       beautifulsoup4
+      pyyaml
       defusedxml
+      icmplib
       pydantic
-      pyyaml
       requests
     ];
 
@@ -71,8 +73,9 @@ let
     ];
 
     disabledTestPaths = [
-      # test requires `har_capture`
+      # tests require `har_capture` module
       "tests/test_check_fixture_pii_urls.py"
+      "tests/test_check_fixture_pii_serials.py"
     ];
   };
 in
