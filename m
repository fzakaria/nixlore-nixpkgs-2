From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tensorflow: 2.4.2 -> 2.4.4
Date: Tue, 14 Dec 2021 16:00:13 +0000
Message-ID: <150729.patch.e2793924314e@nixpkgs.nixlore.dev>
In-Reply-To: <150729@nixpkgs.nixlore.dev>
References: <150729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150729/commits/e2793924314e25b50c94854e6ed80d5f28581b54
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index b9e5bb0c2344..97c2d7a2540f 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -72,7 +72,7 @@ let
 
   tfFeature = x: if x then "1" else "0";
 
-  version = "2.4.2";
+  version = "2.4.4";
   variant = if cudaSupport then "-gpu" else "";
   pname = "tensorflow${variant}";
 
@@ -295,9 +295,12 @@ let
     fetchAttrs = {
       # cudaSupport causes fetch of ncclArchive, resulting in different hashes
       sha256 = if cudaSupport then
-        "10m6qj3kchgxfgb6qh59vc51knm9r9pkng8bf90h00dnggvv8234"
+        "sha256-ZAi093u2AQBBcgs9O2/KqdoZCtupQGzWc/1BNofEpoI="
       else
-        "04a98yrp09nd0p17k0jbzkgjppxs0yma7m5zkfrwgvr4g0w71v68";
+        if stdenv.isDarwin then
+          "sha256-LLjUcM+s69CbAczuAvytoM3jnq+VnF9XUA6lXC1XJoo="
+        else
+          "sha256-yOxwOHgk78ezm7/Uo6oHut8r3/xLgnnCBc0mcLNHSRE=";
     };
 
     buildAttrs = {
