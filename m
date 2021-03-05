From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] prometheus-knot-exporter: reference vm test
Date: Fri, 05 Mar 2021 12:42:15 +0000
Message-ID: <115185.patch.c62eef5675e6@nixpkgs.nixlore.dev>
In-Reply-To: <115185@nixpkgs.nixlore.dev>
References: <115185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115185/commits/c62eef5675e6f8ebeeb04fbb13c529899846cf16
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/knot-exporter.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/prometheus/knot-exporter.nix b/pkgs/servers/monitoring/prometheus/knot-exporter.nix
index f1c4c60531d5..9d99685b5691 100644
--- a/pkgs/servers/monitoring/prometheus/knot-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/knot-exporter.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, lib, python3 }:
+{ stdenv, fetchFromGitHub, lib, python3, nixosTests }:
 
 stdenv.mkDerivation rec {
   pname = "knot-exporter";
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) knot; };
+
   meta = with lib; {
     homepage = "https://github.com/ghedo/knot_exporter";
     description = " Prometheus exporter for Knot DNS";
