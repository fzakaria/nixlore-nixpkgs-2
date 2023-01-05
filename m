From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bind: enable parallel building
Date: Thu, 05 Jan 2023 14:43:19 +0000
Message-ID: <209176.patch.1417a8d8caba@nixpkgs.nixlore.dev>
In-Reply-To: <209176@nixpkgs.nixlore.dev>
References: <209176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209176/commits/1417a8d8caba6a7f35d38ef037f7e1aca234070a
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because non-parallel is slow
---
 pkgs/servers/dns/bind/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
index 116498c966e4..0d38dcbf02d5 100644
--- a/pkgs/servers/dns/bind/default.nix
+++ b/pkgs/servers/dns/bind/default.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation rec {
   '';
 
   doCheck = false; # requires root and the net
+  enableParallelBuilding = true;
 
   passthru.tests = {
     inherit (nixosTests) bind;
