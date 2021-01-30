From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release-cross: remove android
Date: Sat, 30 Jan 2021 04:36:44 +0000
Message-ID: <111255.patch.82a406f53c29@nixpkgs.nixlore.dev>
In-Reply-To: <111255@nixpkgs.nixlore.dev>
References: <111255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111255/commits/82a406f53c293f83b8fbb698636f2cc50f47b6d7
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK these have never succeeded, because the ndk-bundle is too large
for hydra to store. Perhaps it is best to disable this - even if we
bumped the size limit, it would take up a lot of space.
---
 pkgs/top-level/release-cross.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 639c54a8a1e0..9263eada95cf 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -153,9 +153,6 @@ in
   ppc64le = mapTestOnCross lib.systems.examples.powernv linuxCommon;
   ppc64le-musl = mapTestOnCross lib.systems.examples.musl-power linuxCommon;
 
-  android64 = mapTestOnCross lib.systems.examples.aarch64-android-prebuilt linuxCommon;
-  android32 = mapTestOnCross lib.systems.examples.armv7a-android-prebuilt linuxCommon;
-
   wasi32 = mapTestOnCross lib.systems.examples.wasi32 wasiCommon;
 
   msp430 = mapTestOnCross lib.systems.examples.msp430 embedded;
