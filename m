From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-posh: Add themes from source package to store
Date: Wed, 14 Sep 2022 12:01:54 +0000
Message-ID: <191179.patch.8f05641d12be@nixpkgs.nixlore.dev>
In-Reply-To: <191179@nixpkgs.nixlore.dev>
References: <191179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191179/commits/8f05641d12be5bf8283af4162eeb4b26f8ac68e1
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #190711
---
 pkgs/development/tools/oh-my-posh/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/oh-my-posh/default.nix b/pkgs/development/tools/oh-my-posh/default.nix
index 14c9f00cf240..23d8650547ed 100644
--- a/pkgs/development/tools/oh-my-posh/default.nix
+++ b/pkgs/development/tools/oh-my-posh/default.nix
@@ -17,6 +17,13 @@ buildGoModule rec {
 
   ldflags = [ "-s" "-w" "-X" "main.Version=${version}" ];
 
+  tags = [ "netgo" "osusergo" "static_build" ];
+
+  postInstall = ''
+    mkdir -p $out/share/oh-my-posh
+    cp -r ${src}/themes $out/share/oh-my-posh/
+  '';
+
   meta = with lib; {
     description = "A prompt theme engine for any shell";
     homepage = "https://ohmyposh.dev";
