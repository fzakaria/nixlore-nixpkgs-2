From: "Luiz Ribeiro" <luizribeiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/collectd: Disable xencpu plugin on aarch64
Date: Fri, 31 Dec 2021 05:34:19 +0000
Message-ID: <152878.patch.4616dc53dcbc@nixpkgs.nixlore.dev>
In-Reply-To: <152878@nixpkgs.nixlore.dev>
References: <152878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152878/commits/4616dc53dcbceee872dda888ab508efc46ec9552
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

collectd currently cannot be built on aarch64 because xen isn't
available on that platform. xen isn't actually a dependency for
collectd, but just for the xencpu plugin - so this disables the
xencpu plugin to get collectd to build again.

This fixes #148961
---
 pkgs/tools/system/collectd/plugins.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/collectd/plugins.nix b/pkgs/tools/system/collectd/plugins.nix
index 6438a545a485..db6efea3ada9 100644
--- a/pkgs/tools/system/collectd/plugins.nix
+++ b/pkgs/tools/system/collectd/plugins.nix
@@ -122,7 +122,7 @@ let
     write_prometheus.buildInputs = [ protobufc libmicrohttpd ];
     write_redis.buildInputs = [ hiredis ];
     write_riemann.buildInputs = [ protobufc riemann_c_client ];
-    xencpu.buildInputs = [ xen ];
+    xencpu.buildInputs = lib.optionals (!stdenv.isAarch64) [ xen ];
   };
 
   configureFlags = lib.optionals (enabledPlugins != null) (
