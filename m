From: "Amanda Cameron" <amandagcameron+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/steam: Add fonts to /usr/share/fonts in the FHS
Date: Tue, 11 Oct 2022 12:32:52 +0000
Message-ID: <195521.patch.6986e6df6e2b@nixpkgs.nixlore.dev>
In-Reply-To: <195521@nixpkgs.nixlore.dev>
References: <195521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195521/commits/6986e6df6e2b2f626a70a42d1af035c4bbb6e880
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some unity games don't use fontconfig for finding fonts to use on the
system, instead they manually poll /usr/share/fonts and parse the files
themselves. This patch makes it so that the fonts in NixOS are passed
into the FHS.
---
 nixos/modules/programs/steam.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index adbbf5d9ed4b..37b6e6bf8cef 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -6,6 +6,14 @@ let
   cfg = config.programs.steam;
 
   steam = pkgs.steam.override {
+    extraPackages = pkgs: [
+      (pkgs.runCommand "share-fonts" { preferLocalBuild = true; } ''
+        mkdir -p "$out/share/fonts"
+        font_regexp='.*\.\(ttf\|ttc\|otf\|pcf\|pfa\|pfb\|bdf\)\(\.gz\)?'
+        find ${toString config.fonts.fonts} -regex "$font_regexp" \
+          -exec ln -sf -t "$out/share/fonts" '{}' \;
+      '')
+    ];
     extraLibraries = pkgs: with config.hardware.opengl;
       if pkgs.hostPlatform.is64bit
       then [ package ] ++ extraPackages
