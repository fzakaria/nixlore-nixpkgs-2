From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] clickhouse: require big-parallel
Date: Mon, 26 Apr 2021 00:56:02 +0000
Message-ID: <120679.patch.b1173688a83f@nixpkgs.nixlore.dev>
In-Reply-To: <120679@nixpkgs.nixlore.dev>
References: <120679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120679/commits/b1173688a83f7f30f26edf60e9f2ce13ba1187e5
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It takes 7h+ on a "normal" 2-core-allocated Packet builder, and 20m on a
big-parallel machine.
---
 pkgs/servers/clickhouse/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
index 063964b2f6a6..02c0b4aa5e56 100644
--- a/pkgs/servers/clickhouse/default.nix
+++ b/pkgs/servers/clickhouse/default.nix
@@ -70,6 +70,9 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
+  # Builds in 7+h with 2 cores, and ~20m with a big-parallel builder.
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = with lib; {
     homepage = "https://clickhouse.tech/";
     description = "Column-oriented database management system";
