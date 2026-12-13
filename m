From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] gnupth: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 20:23:21 +0000
Message-ID: <602000.patch.900c661a168a@nixpkgs.nixlore.dev>
In-Reply-To: <602000@nixpkgs.nixlore.dev>
References: <602000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602000/commits/900c661a168a9c40cded3420dc9f115d8a9964aa
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnupth/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/gn/gnupth/package.nix b/pkgs/by-name/gn/gnupth/package.nix
index e30d536ef6df..5a4aeefc25e0 100644
--- a/pkgs/by-name/gn/gnupth/package.nix
+++ b/pkgs/by-name/gn/gnupth/package.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0ckjqw5kz5m30srqi87idj7xhpw6bpki43mj07bazjm2qmh3cdbj";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   preConfigure =
     lib.optionalString stdenv.hostPlatform.isAarch32 ''
       configureFlagsArray=("CFLAGS=-DJB_SP=8 -DJB_PC=9")
@@ -28,6 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
   #     pth_uctx.c:31:10: fatal error: pth_p.h: No such file
   enableParallelBuilding = false;
 
+  # pth-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/bin/pth-config
+  '';
+
   meta = {
     description = "GNU Portable Threads library";
     mainProgram = "pth-config";
