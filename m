From: "Dave Gallant" <davegallant@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awscli2: 2.1.7 -> 2.1.17
Date: Sun, 10 Jan 2021 04:45:21 +0000
Message-ID: <108911.patch.d05e7e6cc466@nixpkgs.nixlore.dev>
In-Reply-To: <108911@nixpkgs.nixlore.dev>
References: <108911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108911/commits/d05e7e6cc46682d5477906a3ce1d5075ccde5e6e
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awscli2/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
index a477beac5a0f..d832b00a6eef 100644
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -8,12 +8,12 @@ let
   py = python3.override {
     packageOverrides = self: super: {
       botocore = super.botocore.overridePythonAttrs (oldAttrs: rec {
-        version = "2.0.0dev75";
+        version = "2.0.0dev85";
         src = fetchFromGitHub {
           owner = "boto";
           repo = "botocore";
-          rev = "1a4caa8d1c232e9463febec406a8fedc71cb065c";
-          sha256 = "0z2c9i2ci3f8979si8gcgnsz44ylchjax1f3dhj7pzyb2kcw6zri";
+          rev = "962bb5d356096c57e25a5579d09e4b4d928c886d";
+          sha256 = "09bk8d0r3245kbi96641gvfl3q4jjhw55gjldc2cpml6mv36hhnb";
         };
       });
       prompt_toolkit = super.prompt_toolkit.overridePythonAttrs (oldAttrs: rec {
@@ -29,13 +29,13 @@ let
 in
 with py.pkgs; buildPythonApplication rec {
   pname = "awscli2";
-  version = "2.1.7"; # N.B: if you change this, change botocore to a matching version too
+  version = "2.1.17"; # N.B: if you change this, change botocore to a matching version too
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-cli";
     rev = version;
-    sha256 = "0sxdbc8y5yqcvsk2bxkywdh4fsq90vlsmcm45y0sa3rpza64xs3r";
+    sha256 = "1pla97sylzhvj7r5cschv4bg23hpl0ax1m5cx4291fppjnrn2yp9";
   };
 
   postPatch = ''
