From: "Sarah Netzsch" <cid+git@cid-chan.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vapoursynth: pythonPackages.vapoursynth needs version and src attributes
Date: Sat, 10 Sep 2022 11:09:10 +0000
Message-ID: <190660.patch.dc46f42707e3@nixpkgs.nixlore.dev>
In-Reply-To: <190660@nixpkgs.nixlore.dev>
References: <190660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190660/commits/dc46f42707e3026965998cf405775942f6d7000f
X-GitHub-Login: cid-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, overriding vapoursynth on that python package with
`pkgs.vapoursynth.withPlugins` will fail, complaining that these two
attributes are missing.
---
 pkgs/development/libraries/vapoursynth/plugin-interface.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/vapoursynth/plugin-interface.nix b/pkgs/development/libraries/vapoursynth/plugin-interface.nix
index 95df3c97747f..064893a3dbcd 100644
--- a/pkgs/development/libraries/vapoursynth/plugin-interface.nix
+++ b/pkgs/development/libraries/vapoursynth/plugin-interface.nix
@@ -42,6 +42,7 @@ runCommand "${vapoursynth.name}-with-plugins" {
   nativeBuildInputs = [ makeWrapper ];
   passthru = {
     inherit python3;
+    inherit (vapoursynth) src version;
     withPlugins = plugins': withPlugins (plugins ++ plugins');
   };
 } ''
