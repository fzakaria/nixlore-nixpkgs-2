From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] blocky: embed version info
Date: Tue, 08 Nov 2022 15:26:20 +0000
Message-ID: <200215.patch.c96ea5b98915@nixpkgs.nixlore.dev>
In-Reply-To: <200215@nixpkgs.nixlore.dev>
References: <200215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200215/commits/c96ea5b98915584f42b9a1b4d0b62bb66207ca37
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

  $ blocky version
  [...]
  Version: undefined

After:

  $ blocky version
  [...]
  Version: 0.19
---
 pkgs/applications/networking/blocky/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/blocky/default.nix b/pkgs/applications/networking/blocky/default.nix
index 0f25fd0a8ec9..2d81b642099e 100644
--- a/pkgs/applications/networking/blocky/default.nix
+++ b/pkgs/applications/networking/blocky/default.nix
@@ -21,6 +21,8 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-fsMBL9qyhIrV6eAsqpSaNniibMdYRVBnl2KCzStvMGQ=";
 
+  ldflags = [ "-X github.com/0xERR0R/blocky/util.Version=${version}" ];
+
   meta = with lib; {
     description = "Fast and lightweight DNS proxy as ad-blocker for local network with many features.";
     homepage = "https://0xerr0r.github.io/blocky";
