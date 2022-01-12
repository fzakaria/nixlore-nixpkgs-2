From: "John Rinehart" <john.rinehart@ardanlabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] refactor: inline the license
Date: Wed, 12 Jan 2022 20:21:00 +0000
Message-ID: <154802.patch.667f75ee1c9a@nixpkgs.nixlore.dev>
In-Reply-To: <154802@nixpkgs.nixlore.dev>
References: <154802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154802/commits/667f75ee1c9a55023ccf1f118e36b30794fe6bef
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                                   | 6 ------
 pkgs/applications/misc/nosql-workbench/default.nix | 6 +++++-
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index f7cd3c29455d..ee71488263a9 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -838,12 +838,6 @@ in mkLicense lset) ({
     fullName = "No Limit Public License";
   };
 
-  nosql-workbench = {
-    fullName = "NoSQL Workbench License Agreement";
-    url = "https://aws.amazon.com/nosql/nosql-workbench-license/";
-    free = false;
-  };
-
   nposl3 = {
     spdxId = "NPOSL-3.0";
     fullName = "Non-Profit Open Software License 3.0";
diff --git a/pkgs/applications/misc/nosql-workbench/default.nix b/pkgs/applications/misc/nosql-workbench/default.nix
index 02b1bf8c6035..b75a6834652b 100644
--- a/pkgs/applications/misc/nosql-workbench/default.nix
+++ b/pkgs/applications/misc/nosql-workbench/default.nix
@@ -48,7 +48,11 @@ appimageTools.wrapType2 rec {
     description = "NoSQL Workbench for Amazon DynamoDB is a cross-platform client-side application for modern database development and operations and is available for Windows and macOS";
     homepage = "https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/workbench.html";
     platforms = [ "x86_64-linux" ];
-    license = licenses.nosql-workbench;
+    license = {
+      fullName = "NoSQL Workbench License Agreement";
+      url = "https://aws.amazon.com/nosql/nosql-workbench-license/";
+      free = false;
+    };
     maintainers = with maintainers; [ johnrichardrinehart ];
   };
 }
