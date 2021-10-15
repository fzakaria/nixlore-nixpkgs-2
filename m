From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/specialisation: Add type for configuration
Date: Fri, 15 Oct 2021 08:53:00 +0000
Message-ID: <141733.patch.4994a54bb772@nixpkgs.nixlore.dev>
In-Reply-To: <141733@nixpkgs.nixlore.dev>
References: <141733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141733/commits/4994a54bb772f0ca8671c34c74526b5cef195ff1
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #76184
---
 nixos/modules/system/activation/top-level.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 026fd1791d33..e68c267320d8 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -177,6 +177,7 @@ in
           };
 
           options.configuration = mkOption {
+            type = with types; oneOf [ attrs (functionTo attrs) path ];
             default = {};
             description = "Arbitrary NixOS configuration options.";
           };
