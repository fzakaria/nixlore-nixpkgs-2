From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskspooler: remove due to duplication of ts
Date: Mon, 10 Jan 2022 14:21:40 +0000
Message-ID: <154288.patch.6b24a8475269@nixpkgs.nixlore.dev>
In-Reply-To: <154288@nixpkgs.nixlore.dev>
References: <154288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154288/commits/6b24a847526922b7f17658946e06acfbc01c22dc
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/taskspooler/default.nix | 32 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/tools/system/taskspooler/default.nix

diff --git a/pkgs/tools/system/taskspooler/default.nix b/pkgs/tools/system/taskspooler/default.nix
deleted file mode 100644
index 269259547781..000000000000
--- a/pkgs/tools/system/taskspooler/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ stdenv, lib, fetchurl, makeWrapper, coreutils }:
-
-stdenv.mkDerivation rec {
-  pname = "taskspooler";
-  version = "1.0.1";
-
-  src = fetchurl {
-    url = "https://vicerveza.homeunix.net/%7Eviric/wsgi-bin/hgweb.wsgi/ts/archive/7cf9a8bda6d3.tar.gz";
-    sha256 = "11i21s8sdmjl4gy5f3dyfsxsmg1japgs4r5ym0b3jdyp99xhpbl1";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace "PREFIX?=/usr/local" "PREFIX=$out"
-  '';
-
-  postFixup = ''
-    wrapProgram $out/bin/ts \
-      --set-default TS_SLOTS "$(${coreutils}/bin/nproc --all)"
-  '';
-
-  meta = with lib; {
-    description = "Simple single node task scheduler";
-    homepage = "https://vicerveza.homeunix.net/~viric/wsgi-bin/hgweb.wsgi/ts";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.sheepforce ];
-    mainProgram = "ts";
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 73e15e89f27e..8af0e9ca5bf1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1611,6 +1611,7 @@ mapAliases ({
 
   tahoelafs = throw "'tahoelafs' has been renamed to/replaced by 'tahoe-lafs'"; # Converted to throw 2022-02-22
   tangogps = foxtrotgps; # Added 2020-01-26
+  taskspooler = ts;
   taplo-cli = taplo; # Added 2022-07-30
   taplo-lsp = taplo; # Added 2022-07-30
   tdesktop = telegram-desktop; # Added 2023-04-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01aa8b59017b..ae344802c7f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29049,8 +29049,6 @@ with pkgs;
 
   takao = callPackage ../data/fonts/takao { };
 
-  taskspooler = callPackage ../tools/system/taskspooler { };
-
   tamsyn = callPackage ../data/fonts/tamsyn { };
 
   tamzen = callPackage ../data/fonts/tamzen { };
