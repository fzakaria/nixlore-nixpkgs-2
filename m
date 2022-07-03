From: "Yaya" <mak@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arch-install-scripts: drop
Date: Sun, 03 Jul 2022 18:13:56 +0000
Message-ID: <180031.patch.9848877772f1@nixpkgs.nixlore.dev>
In-Reply-To: <180031@nixpkgs.nixlore.dev>
References: <180031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180031/commits/9848877772f1ae7e2a420dfb2b84217a8aa7b3e8
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/arch-install-scripts/default.nix     | 79 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 2 files changed, 81 deletions(-)
 delete mode 100644 pkgs/tools/misc/arch-install-scripts/default.nix

diff --git a/pkgs/tools/misc/arch-install-scripts/default.nix b/pkgs/tools/misc/arch-install-scripts/default.nix
deleted file mode 100644
index c89e575e8eb0..000000000000
--- a/pkgs/tools/misc/arch-install-scripts/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{ lib
-, resholve
-, fetchFromGitHub
-, asciidoc
-, bash
-, coreutils
-, gawk
-, gnum4
-, util-linux
-}:
-
-resholve.mkDerivation rec {
-  pname = "arch-install-scripts";
-  version = "24";
-
-  src = fetchFromGitHub {
-    owner = "archlinux";
-    repo = "arch-install-scripts";
-    rev = "v${version}";
-    sha256 = "06rydiliis34lbz5fsayhbczs1xqi1a80jnhxafpjf6k3rfji6iq";
-  };
-
-  nativeBuildInputs = [ asciidoc gnum4 ];
-
-  preBuild = ''
-    substituteInPlace ./Makefile \
-      --replace "PREFIX = /usr/local" "PREFIX ?= /usr/local"
-
-    # https://github.com/archlinux/arch-install-scripts/pull/10
-    substituteInPlace ./common \
-      --replace "print '%s' \"\$1\"" "printf '%s' \"\$1\""
-  '';
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  doCheck = true;
-
-  solutions = {
-    # Give each solution a short name. This is what you'd use to
-    # override its settings, and it shows in (some) error messages.
-    profile = {
-      # the only *required* arguments are the 3 below
-
-      # Specify 1 or more $out-relative script paths. Unlike many
-      # builders, resholve.mkDerivation modifies the output files during
-      # fixup (to correctly resolve in-package sourcing).
-      scripts = [ "bin/arch-chroot" "bin/genfstab" "bin/pacstrap" ];
-
-      # "none" for no shebang, "${bash}/bin/bash" for bash, etc.
-      interpreter = "${bash}/bin/bash";
-
-      # packages resholve should resolve executables from
-      inputs = [ coreutils gawk util-linux ];
-
-      # TODO: no good way to resolve mount/umount in Nix builds for now
-      # see https://github.com/abathur/resholve/issues/29
-      fake = {
-        external = [ "mount" "umount" ];
-      };
-
-      # TODO: remove the execer lore override below after
-      # https://github.com/abathur/binlore/issues/1
-      execer = [
-        "cannot:${util-linux}/bin/unshare"
-      ];
-    };
-  };
-
-  meta = with lib; {
-    description = "Useful scripts for installing Arch Linux";
-    longDescription = ''
-      A small suite of scripts aimed at automating some menial tasks when installing Arch Linux.
-    '';
-    homepage = "https://github.com/archlinux/arch-install-scripts";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ yayayayaka ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed03cb2a9aaa..4902121fa9c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1142,8 +1142,6 @@ with pkgs;
 
   aquosctl = callPackage ../tools/misc/aquosctl { };
 
-  arch-install-scripts = callPackage ../tools/misc/arch-install-scripts {};
-
   audible-cli = callPackage ../tools/misc/audible-cli { };
 
   auditwheel = callPackage ../tools/package-management/auditwheel { };
