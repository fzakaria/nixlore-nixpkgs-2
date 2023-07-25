From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] apparmor: fix invalid reference when withPython=false
Date: Tue, 25 Jul 2023 06:04:14 +0000
Message-ID: <245322.patch.dfa5b1ca395e@nixpkgs.nixlore.dev>
In-Reply-To: <245322@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322/commits/dfa5b1ca395e2d7157fe0e378fc18f791c172d11
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes a bug exposed by #25322.
---
 pkgs/os-specific/linux/apparmor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
index 1a2aa2943055..64c33fed748b 100644
--- a/pkgs/os-specific/linux/apparmor/default.nix
+++ b/pkgs/os-specific/linux/apparmor/default.nix
@@ -143,7 +143,7 @@ let
       perl
       python
       libapparmor
-      libapparmor.python
+      (libapparmor.python or null)
     ];
 
     prePatch = prePatchCommon +
