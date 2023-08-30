From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grafana-agent: fix building of go-modules.drv from scratch
Date: Wed, 30 Aug 2023 14:13:50 +0000
Message-ID: <252359.patch.9bf8e19e02bf@nixpkgs.nixlore.dev>
In-Reply-To: <252359@nixpkgs.nixlore.dev>
References: <252359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252359/commits/9bf8e19e02bf98c5c14664bae9aea67c8f1309eb
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unbreaks building the go-modules.drv from source (read: not substituted
from cache.nixos.org).

Regression from cc4dcc08be45ee7889e99a4015a6523e641e6e65
---
 pkgs/servers/monitoring/grafana-agent/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/monitoring/grafana-agent/default.nix b/pkgs/servers/monitoring/grafana-agent/default.nix
index 0dd4234e9fcb7..808a999f37dea 100644
--- a/pkgs/servers/monitoring/grafana-agent/default.nix
+++ b/pkgs/servers/monitoring/grafana-agent/default.nix
@@ -70,6 +70,12 @@ buildGoModule rec {
     popd
   '';
 
+  # do not pass preBuild to go-modules.drv, as it would otherwise fail to build.
+  # but even if it would work, it simply isn't needed in that scope.
+  overrideModAttrs = (_: {
+    preBuild = null;
+  });
+
   # uses go-systemd, which uses libsystemd headers
   # https://github.com/coreos/go-systemd/issues/351
   env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.isLinux [ "-I${lib.getDev systemd}/include" ]);
