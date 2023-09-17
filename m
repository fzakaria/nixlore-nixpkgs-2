From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] linux_xanmod: don't enable FQ_PIE
Date: Sun, 17 Sep 2023 13:46:14 +0000
Message-ID: <255683.patch.04f543f913aa@nixpkgs.nixlore.dev>
In-Reply-To: <255683@nixpkgs.nixlore.dev>
References: <255683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255683/commits/04f543f913aa82d710def9af06572e34b30b1e4b
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream xanmod doesn't and we don't have it on by default either.
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index a3a603caa4a4..0372c6ba0da5 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -30,10 +30,6 @@ let
       TCP_CONG_BBR = yes;
       DEFAULT_BBR = yes;
 
-      # FQ-PIE Packet Scheduling
-      NET_SCH_DEFAULT = yes;
-      DEFAULT_FQ_PIE = yes;
-
       # WineSync driver for fast kernel-backed Wine
       WINESYNC = module;
 
