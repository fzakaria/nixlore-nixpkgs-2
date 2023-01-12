From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] firmware-updater: update vendorHashes
Date: Thu, 12 Jan 2023 01:43:28 +0000
Message-ID: <210287.patch.365a70f0f874@nixpkgs.nixlore.dev>
In-Reply-To: <210287@nixpkgs.nixlore.dev>
References: <210287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210287/commits/365a70f0f87403878fb1a9f49b5be3046129241b
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/firmware/firmware-updater/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/firmware-updater/default.nix b/pkgs/os-specific/linux/firmware/firmware-updater/default.nix
index 04fb8b0fe379..05bee139caf4 100644
--- a/pkgs/os-specific/linux/firmware/firmware-updater/default.nix
+++ b/pkgs/os-specific/linux/firmware/firmware-updater/default.nix
@@ -8,10 +8,10 @@ flutter2.mkFlutterApp {
   pname = "firmware-updater";
   version = "unstable";
 
-  vendorHash =
-    if stdenv.system == "aarch64-linux"
-    then "sha256-+ACmcIKXtGtaYBuwc7jY9hEdIS9qxQCbuxRKJQohX5A="
-    else "sha256-nPblucEpNCBJYpIqx1My6SWq8CjXYuHDG/uphdcrWjQ=";
+  vendorHash = {
+    "x86_64-linux" = "sha256-xWP3SLq0IM1jcJ59OAEqRFMvnR2CphXwzq67iyyon1o=";
+    "aarch64-linux" = "sha256-lymrdwzRdLm+b6pQ/iANJBL1ZQMJZnz8D36GtIdl9L8=";
+  }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
 
   src = fetchFromGitHub {
     owner = "canonical";
