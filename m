From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-camo: remove tests which require network
Date: Wed, 25 May 2022 17:35:33 +0000
Message-ID: <174563.patch.dbed75d12d0b@nixpkgs.nixlore.dev>
In-Reply-To: <174563@nixpkgs.nixlore.dev>
References: <174563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174563/commits/dbed75d12d0b78cdc7b486160648839a10ce0317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/go-camo/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/http/go-camo/default.nix b/pkgs/servers/http/go-camo/default.nix
index 2d1e09aa2775..8a5351d7bf29 100644
--- a/pkgs/servers/http/go-camo/default.nix
+++ b/pkgs/servers/http/go-camo/default.nix
@@ -15,6 +15,11 @@ buildGoModule rec {
 
   ldflags = [ "-s" "-w" "-X=main.ServerVersion=${version}" ];
 
+  preCheck = ''
+    # requires network access
+    rm pkg/camo/proxy_{,filter_}test.go
+  '';
+
   meta = with lib; {
     description = "A camo server is a special type of image proxy that proxies non-secure images over SSL/TLS";
     homepage = "https://github.com/cactus/go-camo";
