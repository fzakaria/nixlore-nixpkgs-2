From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neofetch: remove
Date: Sat, 16 Sep 2023 04:25:09 +0000
Message-ID: <255419.patch.cb8abdf69d83@nixpkgs.nixlore.dev>
In-Reply-To: <255419@nixpkgs.nixlore.dev>
References: <255419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255419/commits/cb8abdf69d833f932f2c42b331bc54c05a920d4e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By soft abandonment.
---
 pkgs/tools/misc/neofetch/default.nix | 63 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/tools/misc/neofetch/default.nix

diff --git a/pkgs/tools/misc/neofetch/default.nix b/pkgs/tools/misc/neofetch/default.nix
deleted file mode 100644
index 806655ffe9f7..000000000000
--- a/pkgs/tools/misc/neofetch/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ lib, stdenvNoCC, fetchFromGitHub, bash, makeWrapper, pciutils
-, x11Support ? true, ueberzug, fetchpatch
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "neofetch";
-  version = "unstable-2021-12-10";
-
-  src = fetchFromGitHub {
-    owner = "dylanaraps";
-    repo = "neofetch";
-    rev = "ccd5d9f52609bbdcd5d8fa78c4fdb0f12954125f";
-    sha256 = "sha256-9MoX6ykqvd2iB0VrZCfhSyhtztMpBTukeKejfAWYW1w=";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/dylanaraps/neofetch/commit/413c32e55dc16f0360f8e84af2b59fe45505f81b.patch";
-      sha256 = "1fapdg9z79f0j3vw7fgi72b54aw4brn42bjsj48brbvg3ixsciph";
-      name = "avoid_overwriting_gio_extra_modules_env_var.patch";
-    })
-    # https://github.com/dylanaraps/neofetch/pull/2114
-    (fetchpatch {
-      url = "https://github.com/dylanaraps/neofetch/commit/c4eb4ec7783bb94cca0dbdc96db45a4d965956d2.patch";
-      sha256 = "sha256-F6Q4dUtfmR28VxLbITiLFJ44FjG4T1Cvuz3a0nLisMs=";
-      name = "update_old_nixos_logo.patch";
-    })
-    # https://github.com/dylanaraps/neofetch/pull/2157
-    (fetchpatch {
-      url = "https://github.com/dylanaraps/neofetch/commit/de253afcf41bab441dc58d34cae654040cab7451.patch";
-      sha256 = "sha256-3i7WnCWNfsRjbenTULmKHft5o/o176imzforNmuoJwo=";
-      name = "improve_detect_nixos_version.patch";
-    })
-  ];
-
-  outputs = [ "out" "man" ];
-
-  strictDeps = true;
-  buildInputs = [ bash ];
-  nativeBuildInputs = [ makeWrapper ];
-  postPatch = ''
-    patchShebangs --host neofetch
-  '';
-
-  postInstall = ''
-    wrapProgram $out/bin/neofetch \
-      --prefix PATH : ${lib.makeBinPath ([ pciutils ] ++ lib.optional x11Support ueberzug) }
-  '';
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "SYSCONFDIR=${placeholder "out"}/etc"
-  ];
-
-  meta = with lib; {
-    description = "A fast, highly customizable system info script";
-    homepage = "https://github.com/dylanaraps/neofetch";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ alibabzo konimex ];
-    mainProgram = "neofetch";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 363e0969e10e..99b3dcce3b53 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1186,6 +1186,7 @@ mapAliases ({
   ncat = throw "'ncat' has been renamed to/replaced by 'nmap'"; # Converted to throw 2022-02-22
   neap = throw "neap was removed from nixpkgs, as it relies on python2"; # Added 2022-01-12
   neochat = libsForQt5.kdeGear.neochat; # added 2022-05-10
+  neofetch = throw "neofetch was removed: upstream had not updated it since 2021-12-10. Seek for alternative fetchers, like hyfetch."; # Added 2023-09-16
   netease-cloud-music = throw "netease-cloud-music has been removed together with deepin"; # Added 2020-08-31
   nettools_mptcp = throw "'nettools_mptcp' has been moved to https://github.com/teto/mptcp-flake"; # Converted to throw 2022-10-04
   networkmanager_fortisslvpn = throw "'networkmanager_fortisslvpn' has been renamed to/replaced by 'networkmanager-fortisslvpn'"; # Converted to throw 2022-02-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d91b07108261..af5cd3fd6d30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11043,8 +11043,6 @@ with pkgs;
 
   neo-cowsay = callPackage ../tools/misc/neo-cowsay { };
 
-  neofetch = callPackage ../tools/misc/neofetch { };
-
   nerdfix = callPackage ../tools/text/nerdfix { };
 
   nerdfonts = callPackage ../data/fonts/nerdfonts { };
