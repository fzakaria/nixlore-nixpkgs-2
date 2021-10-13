From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-kernel: clean up XEN related options in newer kernels
Date: Wed, 13 Oct 2021 13:42:33 +0000
Message-ID: <141505.patch.d4d709c2e56d@nixpkgs.nixlore.dev>
In-Reply-To: <141505@nixpkgs.nixlore.dev>
References: <141505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141505/commits/d4d709c2e56d8e9a525c3f2979f9f653b4d11b65
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream commit 197ecb3802c04499d8ff4f8cb28f6efa008067db renamed XEN_SCRUB_PAGES into XEN_SCRUB_PAGES_DEFAULT.
Also since 01325044dbe47a7dc66b786445727a6de304f328 XEN_STUB is gone and
in 814bbf49dcd0ad642e7ceb8991e57555c5472cce the XEN_TMEM and related XEN_SELFBALLOONING option were dropped.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 2fee060932ed..a2ff60a34800 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -632,6 +632,9 @@ let
       XEN_SAVE_RESTORE            = option yes;
       XEN_SCRUB_PAGES             = whenOlder "4.19" yes;
       XEN_SELFBALLOONING          = whenOlder "5.3" yes;
+      XEN_SCRUB_PAGES_DEFAULT     = whenAtLeast "4.19" (option yes);
+      XEN_STUB                    = whenOlder "5.13" (option yes);
+      XEN_TMEM                    = whenOlder "5.3" (option yes);
     };
 
     media = {
