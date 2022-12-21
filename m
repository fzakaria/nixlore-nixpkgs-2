From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installation-cd-minimal: disable `noXlibs`
Date: Wed, 21 Dec 2022 14:22:01 +0000
Message-ID: <207105.patch.3a8fd0ef47c2@nixpkgs.nixlore.dev>
In-Reply-To: <207105@nixpkgs.nixlore.dev>
References: <207105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207105/commits/3a8fd0ef47c22a1262dbf4ef80936b27cfa13157
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Causes a lot of uncached builds for a negligible decrease in size (822 →
821 MiB currently).
---
 nixos/modules/installer/cd-dvd/installation-cd-minimal.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix b/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
index abf0a5186b6a..7a3bd74cb70a 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
@@ -9,6 +9,9 @@
     ./installation-cd-base.nix
   ];
 
+  # Causes a lot of uncached builds for a negligible decrease in size.
+  environment.noXlibs = lib.mkOverride 500 false;
+
   documentation.man.enable = lib.mkOverride 500 true;
 
   fonts.fontconfig.enable = lib.mkForce false;
