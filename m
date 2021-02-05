From: "Fritz Otlinghaus" <github@otlingha.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/top-level: add specialisation.<name>.configuration type"
Date: Fri, 05 Feb 2021 16:49:14 +0000
Message-ID: <112050.patch.56c42142edb3@nixpkgs.nixlore.dev>
In-Reply-To: <112050@nixpkgs.nixlore.dev>
References: <112050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112050/commits/56c42142edb3f84c0a626f1b65ecaba65e964ce0
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 05fbc82771a0a63473cbd22cdc2367f393ad00f4.
---
 nixos/modules/system/activation/top-level.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 75eb91f2834c..b0f77ca3fb8d 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -173,7 +173,6 @@ in
           };
 
           options.configuration = mkOption {
-            type = types.attrsOf types.anything;
             default = {};
             description = "Arbitrary NixOS configuration options.";
           };
