From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coredns: fix build on darwin
Date: Tue, 22 Aug 2023 11:54:16 +0000
Message-ID: <250749.patch.6ecad08fd402@nixpkgs.nixlore.dev>
In-Reply-To: <250749@nixpkgs.nixlore.dev>
References: <250749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250749/commits/6ecad08fd402650240791b8319164fecbf6cc432
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/coredns/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
index d659dfeff74bf..bdfff1d02c9b8 100644
--- a/pkgs/servers/dns/coredns/default.nix
+++ b/pkgs/servers/dns/coredns/default.nix
@@ -38,6 +38,8 @@ buildGoModule rec {
     installManPage man/*
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     homepage = "https://coredns.io";
     description = "A DNS server that runs middleware";
