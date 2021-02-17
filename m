From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-systemd-exporter: fix typo, reference vm test
Date: Wed, 17 Feb 2021 07:30:01 +0000
Message-ID: <113370.patch.344b02919ee4@nixpkgs.nixlore.dev>
In-Reply-To: <113370@nixpkgs.nixlore.dev>
References: <113370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113370/commits/344b02919ee4d4b9ffbd7ebca44f99a8202f9749
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/systemd-exporter.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/prometheus/systemd-exporter.nix b/pkgs/servers/monitoring/prometheus/systemd-exporter.nix
index 75a36236aa48..96029c99d8c6 100644
--- a/pkgs/servers/monitoring/prometheus/systemd-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/systemd-exporter.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGittHub, }:
+{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
 
 buildGoModule rec {
   pname = "systemd_exporter";
@@ -13,6 +13,8 @@ buildGoModule rec {
     sha256 = "sha256-JDfRHczFnTP9sxA7polUE9qzJhSPIiAU58GBNDYkX4c=";
   };
 
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) systemd; };
+
   meta = with lib; {
     description = "Exporter for systemd unit metrics";
     homepage = "https://github.com/povilasv/systemd_exporter";
