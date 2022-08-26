From: "Daniel Fitzpatrick" <crinklywrappr@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] apply requested changes
Date: Fri, 26 Aug 2022 04:14:39 +0000
Message-ID: <188351.patch.19989cf1e99b@nixpkgs.nixlore.dev>
In-Reply-To: <188351@nixpkgs.nixlore.dev>
References: <188351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188351/commits/19989cf1e99b0f30ec5307b9c2a059f7001e6d11
X-GitHub-Login: crinklywrappr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   | 12 ++++++------
 pkgs/tools/misc/tdfgo/default.nix |  6 ++++--
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 62e8c63de4b1..8e7bd3bac363 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2719,6 +2719,12 @@
     githubId = 34543609;
     name = "creator54";
   };
+  crinklywrappr = {
+    email = "crinklywrappr@pm.me";
+    name = "Daniel Fitzpatrick";
+    github = "crinklywrappr";
+    githubId = 56522;
+  };
   cript0nauta = {
     email = "shareman1204@gmail.com";
     github = "cript0nauta";
@@ -15087,10 +15093,4 @@
     github = "yisuidenghua";
     githubId = 102890144;
   };
-  crinklywrappr = {
-    email = "crinklywrappr@pm.me";
-    name = "Daniel Fitzpatrick";
-    github = "crinklywrappr";
-    githubId = 56522;
-  };
 }
diff --git a/pkgs/tools/misc/tdfgo/default.nix b/pkgs/tools/misc/tdfgo/default.nix
index 1c16e3f77b35..029bb7565953 100644
--- a/pkgs/tools/misc/tdfgo/default.nix
+++ b/pkgs/tools/misc/tdfgo/default.nix
@@ -2,13 +2,15 @@
 
 buildGo118Module rec {
   pname = "tdfgo";
-  version = "v0.0.0-9f0b3315eed32409639a05aca55d7a0252681193";
+  version = "unstable-2022-08-25";
+
   src = fetchFromGitHub {
     owner = "digitallyserviced";
     repo = "tdfgo";
     rev = "9f0b3315eed32409639a05aca55d7a0252681193";
     sha256 = "sha256-Lr4+bXdVxYbCXKVzE+fjeLD559HuABK6lOLJ0sBBGNY=";
   };
+
   vendorSha256 = "sha256-T6PSs5NfXSXvzlq67rIDbzURyA+25df3nMMfufo0fow=";
 
   meta = with lib; {
@@ -17,6 +19,6 @@ buildGo118Module rec {
     homepage = "https://github.com/digitallyserviced/tdfgo";
     license = licenses.cc0;
     platforms = platforms.linux;
-    maintainers = with maintainers; [crinklywrappr];
+    maintainers = with maintainers; [ crinklywrappr ];
   };
 }
