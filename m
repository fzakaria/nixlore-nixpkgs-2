From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] home-assistant: support abode component
Date: Thu, 02 Feb 2023 04:26:42 +0000
Message-ID: <214108.patch.e6638023aa7d@nixpkgs.nixlore.dev>
In-Reply-To: <214108@nixpkgs.nixlore.dev>
References: <214108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214108/commits/e6638023aa7d87f38e1d410f653ead0e31be6043
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 189c09afa42f..1d1e2a94ae11 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -7,7 +7,8 @@
     "3_day_blinds" = ps: with ps; [
     ];
     "abode" = ps: with ps; [
-    ]; # missing inputs: jaraco.abode
+      jaraco-abode
+    ];
     "accuweather" = ps: with ps; [
       accuweather
     ];
@@ -4427,6 +4428,7 @@
   };
   # components listed in tests/components for which all dependencies are packaged
   supportedComponentsWithTests = [
+    "abode"
     "accuweather"
     "acmeda"
     "adax"
