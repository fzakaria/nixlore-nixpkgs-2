From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] victoriametrics: allow binding to localhost on darwin
Date: Sat, 08 Jul 2023 22:25:30 +0000
Message-ID: <242354.patch.e9681408bc11@nixpkgs.nixlore.dev>
In-Reply-To: <242354@nixpkgs.nixlore.dev>
References: <242354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242354/commits/e9681408bc110645b3ec16847a4ee8ce50e06a93
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required to fix tests as they bind to localhost
---
 pkgs/servers/nosql/victoriametrics/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/nosql/victoriametrics/default.nix b/pkgs/servers/nosql/victoriametrics/default.nix
index 5b3d8295c192..2ff96b760f16 100644
--- a/pkgs/servers/nosql/victoriametrics/default.nix
+++ b/pkgs/servers/nosql/victoriametrics/default.nix
@@ -34,6 +34,8 @@ buildGoModule rec {
     export ldflags=''${ldflags//=${version}/=}
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   passthru.tests = { inherit (nixosTests) victoriametrics; };
 
   meta = with lib; {
