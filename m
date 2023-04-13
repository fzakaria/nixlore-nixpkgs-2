From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] grafana-agent: remove obsolete test fix in `preBuild` hook
Date: Thu, 13 Apr 2023 06:59:56 +0000
Message-ID: <225973.patch.bde538be9f58@nixpkgs.nixlore.dev>
In-Reply-To: <225973@nixpkgs.nixlore.dev>
References: <225973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225973/commits/bde538be9f588200fb958f455b1d3e8f50d500f4
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as `node_exporter_test.go` does no longer need access to `/sys`
---
 pkgs/servers/monitoring/grafana-agent/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana-agent/default.nix b/pkgs/servers/monitoring/grafana-agent/default.nix
index 720689854e4a..3f52dec41ff2 100644
--- a/pkgs/servers/monitoring/grafana-agent/default.nix
+++ b/pkgs/servers/monitoring/grafana-agent/default.nix
@@ -41,11 +41,6 @@ buildGoModule rec {
   # https://github.com/coreos/go-systemd/issues/351
   env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.isLinux [ "-I${lib.getDev systemd}/include" ]);
 
-  # tries to access /sys: https://github.com/grafana/agent/issues/333
-  preBuild = ''
-    rm pkg/integrations/node_exporter/node_exporter_test.go
-  '';
-
   # go-systemd uses libsystemd under the hood, which does dlopen(libsystemd) at
   # runtime.
   # Add to RUNPATH so it can be found.
