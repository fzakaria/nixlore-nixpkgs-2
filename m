From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] past-time: add changelog to meta
Date: Wed, 07 Jun 2023 22:06:02 +0000
Message-ID: <236537.patch.e2167c6ff096@nixpkgs.nixlore.dev>
In-Reply-To: <236537@nixpkgs.nixlore.dev>
References: <236537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236537/commits/e2167c6ff096d8b92442a15768d7aa93acb34951
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
---
 pkgs/tools/misc/past-time/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/past-time/default.nix b/pkgs/tools/misc/past-time/default.nix
index cc4a40078624..3079b69ad348 100644
--- a/pkgs/tools/misc/past-time/default.nix
+++ b/pkgs/tools/misc/past-time/default.nix
@@ -10,11 +10,12 @@
 buildPythonApplication rec {
   pname = "past-time";
   version = "0.2.1";
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "fabaff";
     repo = pname;
-    rev = version;
+    rev = "refs/tags/${version}";
     sha256 = "0yhc0630rmcx4ia9y6klpx002mavfmqf1s3jb2gz54jlccwqbfgl";
   };
 
@@ -28,11 +29,14 @@ buildPythonApplication rec {
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "past_time" ];
+  pythonImportsCheck = [
+    "past_time"
+  ];
 
   meta = with lib; {
     description = "Tool to visualize the progress of the year based on the past days";
     homepage = "https://github.com/fabaff/past-time";
+    changelog = "https://github.com/fabaff/past-time/releases/tag/${version}";
     license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ fab ];
   };
