From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kea: add prometheus-exporter to passthru tests
Date: Thu, 13 Oct 2022 03:43:11 +0000
Message-ID: <195765.patch.d4877de9c9d6@nixpkgs.nixlore.dev>
In-Reply-To: <195765@nixpkgs.nixlore.dev>
References: <195765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195765/commits/d4877de9c9d6f5ae25f5f318057df0507e80d936
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And reorganize passthru.tests, due to naming clash between kea and
prometheus-exporters.kea when relying on inherit.
---
 pkgs/tools/networking/kea/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/kea/default.nix b/pkgs/tools/networking/kea/default.nix
index 13540b7e6247..e03e013f9ba0 100644
--- a/pkgs/tools/networking/kea/default.nix
+++ b/pkgs/tools/networking/kea/default.nix
@@ -75,7 +75,9 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   passthru.tests = {
-    inherit (nixosTests) kea systemd-networkd-ipv6-prefix-delegation;
+    kea = nixosTests.kea;
+    prefix-delegation = nixosTests.systemd-networkd-ipv6-prefix-delegation;
+    prometheus-exporter = nixosTests.prometheus-exporters.kea;
   };
 
   meta = with lib; {
