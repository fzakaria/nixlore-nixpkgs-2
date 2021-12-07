From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: use elixir 1.12
Date: Tue, 07 Dec 2021 00:08:09 +0000
Message-ID: <149169.patch.af65670f4a1b@nixpkgs.nixlore.dev>
In-Reply-To: <149169@nixpkgs.nixlore.dev>
References: <149169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149169/commits/af65670f4a1b14adc97e37145243b3260d0bb54f
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pleroma doesn't build with elixir 1.13.

This is a bit ugly, because there is no way to get a beamPackages with a
custom elixir version.
---
 pkgs/servers/pleroma/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
index f8092419215d..49a7d6ea22d5 100644
--- a/pkgs/servers/pleroma/default.nix
+++ b/pkgs/servers/pleroma/default.nix
@@ -3,9 +3,16 @@
 , file, cmake
 , nixosTests, writeText
 , ...
-}:
+}@inputs:
 
-beamPackages.mixRelease rec {
+let
+  beamPackages = inputs.beamPackages // rec {
+    elixir = inputs.beamPackages.elixir_1_12;
+    buildMix = inputs.beamPackages.buildMix.override { inherit elixir; };
+    mixRelease = inputs.beamPackages.mixRelease.override { inherit elixir; };
+  };
+
+in beamPackages.mixRelease rec {
   pname = "pleroma";
   version = "2.4.1";
 
