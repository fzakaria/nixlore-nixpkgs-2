From: "Ryan Swart" <serjndestroy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger-live-desktop: fix missing gschema settings
Date: Sat, 12 Dec 2020 06:16:08 +0000
Message-ID: <106711.patch.1af4b12698e4@nixpkgs.nixlore.dev>
In-Reply-To: <106711@nixpkgs.nixlore.dev>
References: <106711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106711/commits/1af4b12698e4f0149db7a7fc7dcf7a6cc94e5512
X-GitHub-Login: ryanswrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issue to #89089
---
 pkgs/applications/blockchains/ledger-live-desktop/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
index 4c64c595fefb..37fc0a1ba834 100644
--- a/pkgs/applications/blockchains/ledger-live-desktop/default.nix
+++ b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
@@ -9,6 +9,7 @@ let
     url = "https://github.com/LedgerHQ/${pname}/releases/download/v${version}/${pname}-${version}-linux-x86_64.AppImage";
     sha256 = "19sx9n5mij68v07vy65h1c16rgbpll3kagr437cjb7r95k3nk2zn";
   };
+  extraPkgs = pkgs: with pkgs; [ wrapGAppsHook ];
 
   appimageContents = appimageTools.extractType2 {
     inherit name src;
