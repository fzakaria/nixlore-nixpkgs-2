From: "imurillus" <4948877+discite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cryptomator: 1.6.14 -> 1.8.0
Date: Thu, 04 May 2023 19:17:23 +0000
Message-ID: <229950.patch.3ad0e8de1c4e@nixpkgs.nixlore.dev>
In-Reply-To: <229950@nixpkgs.nixlore.dev>
References: <229950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229950/commits/3ad0e8de1c4ec4cc123cae395659bea4921663a2
X-GitHub-Login: evil5519
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposing an update to cryptomator package, hope is enough to update

* SHA256 has generated with
nix-shell -p nix-prefetch-git jq --run "nix --extra-experimental-features nix-command hash to-sri sha256:\$(nix-prefetch-git --url https://github.com/cryptomator/cryptomator/ --quiet --rev 1.8.0 | jq -r '.sha256')"
---
 pkgs/tools/security/cryptomator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
index b6a1726dd6a3..26d5698ee78f 100644
--- a/pkgs/tools/security/cryptomator/default.nix
+++ b/pkgs/tools/security/cryptomator/default.nix
@@ -6,13 +6,13 @@
 
 let
   pname = "cryptomator";
-  version = "1.6.14";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "cryptomator";
     repo = "cryptomator";
     rev = version;
-    sha256 = "sha256-ArOYL3xj2HiXXu1Bymd5mciMsmikCDvxr5M3LMqZgYA=";
+    sha256 = "sha256-4MjF2PDH0JB1biY4HO2wOC0i6EIGSlzkK6tDm8nzvIo=";
   };
 
   # perform fake build to make a fixed-output derivation out of the files downloaded from maven central (120MB)
