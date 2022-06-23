From: "Varun Madiath" <github@madiathv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {jesec,rakshasa}-rtorrent: allow passthrough of dependency.
Date: Thu, 23 Jun 2022 21:43:45 +0000
Message-ID: <178805.patch.955567fba80f@nixpkgs.nixlore.dev>
In-Reply-To: <178805@nixpkgs.nixlore.dev>
References: <178805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178805/commits/955567fba80fa11e06aab378087b911eae212443
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously it was not possible to access the libtorrent dependency
---
 pkgs/applications/networking/p2p/jesec-rtorrent/default.nix   | 4 ++++
 .../applications/networking/p2p/rakshasa-rtorrent/default.nix | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/p2p/jesec-rtorrent/default.nix b/pkgs/applications/networking/p2p/jesec-rtorrent/default.nix
index a760a0f96c35..df314b6591c2 100644
--- a/pkgs/applications/networking/p2p/jesec-rtorrent/default.nix
+++ b/pkgs/applications/networking/p2p/jesec-rtorrent/default.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-i7c1jSawHshj1kaXl8tdpelIKU24okeg9K5/+ht6t2k=";
   };
 
+  passthru = {
+    inherit libtorrent;
+  };
+
   nativeBuildInputs = [
     cmake
   ];
diff --git a/pkgs/applications/networking/p2p/rakshasa-rtorrent/default.nix b/pkgs/applications/networking/p2p/rakshasa-rtorrent/default.nix
index f166f6d0e29f..fa459137f199 100644
--- a/pkgs/applications/networking/p2p/rakshasa-rtorrent/default.nix
+++ b/pkgs/applications/networking/p2p/rakshasa-rtorrent/default.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-HTwAs8dfZVXfLRNiT6QpjKGnuahHfoMfYWqdKkedUL0=";
   };
 
+  passthru = {
+    inherit libtorrent;
+  };
+
   nativeBuildInputs = [
     autoconf-archive
     autoreconfHook
