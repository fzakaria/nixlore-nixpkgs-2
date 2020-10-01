From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriametrics: add passthru.tests
Date: Thu, 01 Oct 2020 09:59:12 +0000
Message-ID: <99250.patch.1ef22a5d1f98@nixpkgs.nixlore.dev>
In-Reply-To: <99250@nixpkgs.nixlore.dev>
References: <99250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99250/commits/1ef22a5d1f9839a2ade975e75b1661c1111d01c8
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/victoriametrics/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/victoriametrics/default.nix b/pkgs/servers/nosql/victoriametrics/default.nix
index b41861768d86..d74a88474a6c 100644
--- a/pkgs/servers/nosql/victoriametrics/default.nix
+++ b/pkgs/servers/nosql/victoriametrics/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoPackage, fetchFromGitHub, nixosTests }:
 
 buildGoPackage rec {
   pname = "VictoriaMetrics";
@@ -15,6 +15,8 @@ buildGoPackage rec {
 
   buildFlagsArray = [ "-ldflags=-s -w -X ${goPackagePath}/lib/buildinfo.Version=${version}" ];
 
+  passthru.tests = { inherit (nixosTests) victoriametrics; };
+
   meta = with lib; {
     homepage = "https://victoriametrics.com/";
     description = "fast, cost-effective and scalable time series database, long-term remote storage for Prometheus";
