From: "Armeen Mahdian" <mahdianarmeen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bud: remove
Date: Sun, 13 Mar 2022 21:30:52 +0000
Message-ID: <164044.patch.386baadbc788@nixpkgs.nixlore.dev>
In-Reply-To: <164044@nixpkgs.nixlore.dev>
References: <164044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164044/commits/386baadbc7882b39c7bf640ff0b55c6de14cd861
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivated by #148779 and an unmaintained upstream.
---
 pkgs/tools/networking/bud/default.nix | 39 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/tools/networking/bud/default.nix

diff --git a/pkgs/tools/networking/bud/default.nix b/pkgs/tools/networking/bud/default.nix
deleted file mode 100644
index 3fa3988dfa07..000000000000
--- a/pkgs/tools/networking/bud/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, python2, util-linux }:
-
-stdenv.mkDerivation {
-  pname = "bud";
-  version = "0.34.1";
-
-  src = fetchFromGitHub {
-    owner = "indutny";
-    repo = "bud";
-    rev = "b112852c9667632f692d2ce3dcd9a8312b61155a";
-    sha256 = "sha256-sHXwxWCCVL8Wyo6PAjbA2jj7FXOjCAOezaYKRgk12SM=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    python2 python2.pkgs.gyp
-  ] ++ lib.optional stdenv.isLinux util-linux;
-
-  strictDeps = true;
-
-  buildPhase = ''
-    python ./gyp_bud -f make
-    make -C out
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp out/Release/bud $out/bin
-  '';
-
-  meta = with lib; {
-    description = "A TLS terminating proxy";
-    license     = licenses.mit;
-    platforms   = platforms.linux;
-    # Does not build on aarch64-linux.
-    badPlatforms = [ "aarch64-linux" ];
-    maintainers = with maintainers; [ cstrahan ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2731c0bd3fc7..b478a80b1239 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -113,6 +113,7 @@ mapAliases ({
   bird2 = bird; # Added 2022-02-21
   bird6 = throw "bird6 was dropped. Use bird instead, which has support for both ipv4/ipv6"; # Added 2022-02-21
   btrfsProgs = throw "'btrfsProgs' has been renamed to/replaced by 'btrfs-progs'"; # Converted to throw 2022-02-22
+  bud = throw "bud has been removed: abandoned by upstream"; # Added 2022-03-14
 
   # bitwarden_rs renamed to vaultwarden with release 1.21.0 (2021-04-30)
   bitwarden_rs = vaultwarden;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 705900fdbd0e..9db48f56cf78 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4094,8 +4094,6 @@ with pkgs;
 
   btar = callPackage ../tools/backup/btar { };
 
-  bud = callPackage ../tools/networking/bud { };
-
   bump2version = python3Packages.callPackage ../applications/version-management/git-and-tools/bump2version { };
 
   bumpver = callPackage ../applications/version-management/bumpver { };
