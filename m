From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] btrfs-progs: remove ancient gcc workaround
Date: Sun, 30 May 2021 15:50:37 +0000
Message-ID: <124974.patch.adf59f1d6dd5@nixpkgs.nixlore.dev>
In-Reply-To: <124974@nixpkgs.nixlore.dev>
References: <124974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124974/commits/adf59f1d6dd5f60dc812258f891fa761c934a52c
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you really need to build btrfs-progs with gcc 4.8 on ARM, add this back with
optionalString and substituteInPlace.
---
 pkgs/tools/filesystems/btrfs-progs/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
index 43b110bc5e61..7984923f3bdb 100644
--- a/pkgs/tools/filesystems/btrfs-progs/default.nix
+++ b/pkgs/tools/filesystems/btrfs-progs/default.nix
@@ -42,10 +42,6 @@ stdenv.mkDerivation rec {
   # for python cross-compiling
   _PYTHON_HOST_PLATFORM = stdenv.hostPlatform.config;
 
-  # gcc bug with -O1 on ARM with gcc 4.8
-  # This should be fine on all platforms so apply universally
-  postPatch = "sed -i s/-O1/-O2/ configure";
-
   postInstall = ''
     install -v -m 444 -D btrfs-completion $out/share/bash-completion/completions/btrfs
   '';
