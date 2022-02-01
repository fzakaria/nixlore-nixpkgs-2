From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] applyPatches args
Date: Tue, 01 Feb 2022 12:36:32 +0000
Message-ID: <157693.patch.94cc607fa695@nixpkgs.nixlore.dev>
In-Reply-To: <157693@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693/commits/94cc607fa6958cdcfe3789ebe49588687f8a15b0
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/misc/zammad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
index e267bb52dcdc..27d5a7555fbb 100644
--- a/pkgs/applications/networking/misc/zammad/default.nix
+++ b/pkgs/applications/networking/misc/zammad/default.nix
@@ -21,7 +21,7 @@ let
   pname = "zammad";
   version = "5.0.2";
 
-  sourceDir = applyPatches "zammad-patched" {
+  sourceDir = applyPatches {
 
     src = fetchFromGitHub (builtins.fromJSON (builtins.readFile ./source.json));
 
