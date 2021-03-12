From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] prometheus-jitsi-exporter: reference vm test
Date: Fri, 12 Mar 2021 10:13:58 +0000
Message-ID: <116037.patch.52fa5e9612f6@nixpkgs.nixlore.dev>
In-Reply-To: <116037@nixpkgs.nixlore.dev>
References: <116037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116037/commits/52fa5e9612f61781ee0bf2efdf784f93c0fbb2e3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/jitsi-exporter.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/prometheus/jitsi-exporter.nix b/pkgs/servers/monitoring/prometheus/jitsi-exporter.nix
index 60cdf32a598e..b68b1681919b 100644
--- a/pkgs/servers/monitoring/prometheus/jitsi-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/jitsi-exporter.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchgit, ... }:
+{ lib, buildGoModule, fetchgit, nixosTests }:
 
 buildGoModule rec {
   pname = "jitsiexporter";
@@ -12,6 +12,8 @@ buildGoModule rec {
 
   vendorSha256 = null;
 
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) jitsi; };
+
   meta = with lib; {
     description = "Export Jitsi Videobridge metrics to Prometheus";
     homepage = "https://git.xsfx.dev/prometheus/jitsiexporter";
