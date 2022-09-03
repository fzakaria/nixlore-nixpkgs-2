From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vladimir.cunat@nic.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird*: 91 -> 102
Date: Sat, 03 Sep 2022 16:46:37 +0000
Message-ID: <189627.patch.f4ef4dbd6e38@nixpkgs.nixlore.dev>
In-Reply-To: <189627@nixpkgs.nixlore.dev>
References: <189627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189627/commits/f4ef4dbd6e384f43a78f28483abdab765ad2060e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream support of 91 branch is already ending around now,
so let's switch the default.
---
 .../networking/mailreaders/thunderbird/packages.nix           | 2 +-
 pkgs/top-level/all-packages.nix                               | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index ab6ea722c6d9..de29ad3a4c25 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, buildMozillaMach, callPackage, fetchurl, fetchpatch, nixosTests }:
 
 rec {
-  thunderbird = thunderbird-91;
+  thunderbird = thunderbird-102;
   thunderbird-91 = (buildMozillaMach rec {
     pname = "thunderbird";
     version = "91.13.0";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0161438cdf5..86d301e62946 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30086,8 +30086,8 @@ with pkgs;
   thunderbird-102 = wrapThunderbird thunderbird-102-unwrapped { };
   thunderbird-102-wayland = wrapThunderbird thunderbird-102-unwrapped { forceWayland = true; };
 
-  thunderbird-bin = thunderbird-bin-91;
-  thunderbird-bin-unwrapped = thunderbird-bin-91-unwrapped;
+  thunderbird-bin = thunderbird-bin-102;
+  thunderbird-bin-unwrapped = thunderbird-bin-102-unwrapped;
 
   thunderbird-bin-102 = wrapThunderbird thunderbird-bin-102-unwrapped {
     applicationName = "thunderbird";
