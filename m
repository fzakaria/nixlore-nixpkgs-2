From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libaom: propagate libvmaf dev output
Date: Sun, 12 Jun 2022 06:57:38 +0000
Message-ID: <177372.patch.d851f063f356@nixpkgs.nixlore.dev>
In-Reply-To: <177372@nixpkgs.nixlore.dev>
References: <177372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177372/commits/d851f063f356a34a17b7d9232c44c9ed516c6309
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the change libaom.dev was missing libvmaf.dev dependency
(because pkgconfig files don't have absolute store paths):

    $ nix path-info -r -f. libaom.dev | unnix
    /<<NIX>>/libunistring-1.0
    /<<NIX>>/libidn2-2.3.2
    /<<NIX>>/glibc-2.35
    /<<NIX>>/gcc-13.0.0-lib
    /<<NIX>>/libvmaf-2.3.1
    /<<NIX>>/libaom-3.3.0
    /<<NIX>>/libaom-3.3.0-bin
    /<<NIX>>/libaom-3.3.0-dev

As a result `gst_all_1.gst-plugins-bad` was failing to build for broken
`aom` depend:

    $ nix build -f. gst_all_1.gst-plugins-bad -L
    ...
    gst-plugins-bad> Package 'libvmaf', required by 'aom', not found

The change propagates dependency explicitly:

    $ nix path-info -r -f. libaom.dev | unnix
    /<<NIX>>/libunistring-1.0
    /<<NIX>>/libidn2-2.3.2
    /<<NIX>>/glibc-2.35
    /<<NIX>>/gcc-13.0.0-lib
    /<<NIX>>/libvmaf-2.3.1
    /<<NIX>>/libaom-3.3.0
    /<<NIX>>/libaom-3.3.0-bin
    /<<NIX>>/libvmaf-2.3.1-dev # <<<-- added
    /<<NIX>>/libaom-3.3.0-dev
---
 pkgs/development/libraries/libaom/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libaom/default.nix b/pkgs/development/libraries/libaom/default.nix
index bed7a33a39b4..326e53beb97a 100644
--- a/pkgs/development/libraries/libaom/default.nix
+++ b/pkgs/development/libraries/libaom/default.nix
@@ -22,7 +22,8 @@ stdenv.mkDerivation rec {
   buildInputs = lib.optionals enableButteraugli [
     libjxl
     libhwy
-  ] ++ lib.optional enableVmaf libvmaf;
+  ];
+  propagatedBuildInputs = lib.optional enableVmaf libvmaf;
 
   preConfigure = ''
     # build uses `git describe` to set the build version
