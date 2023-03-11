From: "Luis Chavarriaga" <luischa123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] revert buildFHSUserEnv -> buildFHSEnv
Date: Sat, 11 Mar 2023 06:50:20 +0000
Message-ID: <220616.patch.b8bd0841991f@nixpkgs.nixlore.dev>
In-Reply-To: <220616@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616/commits/b8bd0841991f776edbd689e7ddc40687241baab5
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/nordvpn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/nordvpn/default.nix b/pkgs/applications/networking/nordvpn/default.nix
index 23b455c29701..a59965b92923 100644
--- a/pkgs/applications/networking/nordvpn/default.nix
+++ b/pkgs/applications/networking/nordvpn/default.nix
@@ -1,4 +1,4 @@
-{ autoPatchelfHook, buildFHSEnv, dpkg, fetchurl, lib, stdenv, sysctl
+{ autoPatchelfHook, buildFHSUserEnv, dpkg, fetchurl, lib, stdenv, sysctl
 , iptables, iproute2, procps, cacert, libxml2, libidn2, zlib, wireguard-tools }:
 
 let
@@ -35,7 +35,7 @@ let
     '';
   };
 
-  nordVPNfhs = buildFHSEnv {
+  nordVPNfhs = buildFHSUserEnv {
     name = "nordvpnd";
     runScript = "nordvpnd";
 
