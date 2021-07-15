From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agdaPackages.iowa-stdlib: don't try to build on Hydra
Date: Thu, 15 Jul 2021 10:39:08 +0000
Message-ID: <130263.patch.c64ddc207193@nixpkgs.nixlore.dev>
In-Reply-To: <130263@nixpkgs.nixlore.dev>
References: <130263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130263/commits/c64ddc2071939288c03e6e10701b11d0198a7df6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's marked as broken which always creates a lot of clutter in hydra
evaluation error pages, so we'll just set hydraPlatforms = [] for now.
---
 pkgs/development/libraries/agda/iowa-stdlib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/agda/iowa-stdlib/default.nix b/pkgs/development/libraries/agda/iowa-stdlib/default.nix
index 1383cff9e55a..ff92e6a0610b 100644
--- a/pkgs/development/libraries/agda/iowa-stdlib/default.nix
+++ b/pkgs/development/libraries/agda/iowa-stdlib/default.nix
@@ -26,6 +26,8 @@ mkDerivation (rec {
     platforms = lib.platforms.unix;
     # broken since Agda 2.6.1
     broken = true;
+    # remove once unbroken
+    hydraPlatforms = lib.platforms.none;
     maintainers = with lib.maintainers; [ alexarice turion ];
   };
 })
