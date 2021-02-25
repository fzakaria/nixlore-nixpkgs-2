From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unzip: avoid hard links
Date: Thu, 25 Feb 2021 16:17:28 +0000
Message-ID: <114371.patch.dc48960780a8@nixpkgs.nixlore.dev>
In-Reply-To: <114371@nixpkgs.nixlore.dev>
References: <114371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114371/commits/dc48960780a854e7708e24e593a64015c589ead9
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NAR archive format we use for cache.nixos.org does not preserve the
information that some files might be hard links to each other.

However, the squashfs format does preserve this information, which means
when creating a squashfs image containing nix store paths that contain
hard links, the squashfs image would be different depending on whether
that nix store path was fetched from cache.nixos.org or built locally.

For this reason I think we should avoid hard links in the nix store.
For more background see https://github.com/NixOS/nixpkgs/issues/114331
---
 pkgs/tools/archivers/unzip/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/archivers/unzip/default.nix b/pkgs/tools/archivers/unzip/default.nix
index e74637ca25ec..5d069c0854da 100644
--- a/pkgs/tools/archivers/unzip/default.nix
+++ b/pkgs/tools/archivers/unzip/default.nix
@@ -69,6 +69,12 @@ stdenv.mkDerivation {
     "prefix=${placeholder "out"}"
   ];
 
+  # Replace hard links with symlinks for reproducibility
+  postFixup = ''
+    rm $out/bin/zipinfo
+    ln -s ./unzip $out/bin/zipinfo
+  '';
+
   setupHook = ./setup-hook.sh;
 
   meta = {
