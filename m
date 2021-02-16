From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Tue, 16 Feb 2021 09:58:27 +0000
Message-ID: <106599.c779722855@nixpkgs.nixlore.dev>
In-Reply-To: <106599@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#issuecomment-779722855
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnss-sdr is failing to build due to https://github.com/boostorg/format/issues/67. This can be fixed by building with latest boost, which requires patching gnuradio.

```diff
diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index b707b361213..fd7299bd5db 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -29,6 +29,7 @@
 , pango
 , gobject-introspection
 , cairo
+, icu
 , qt5
 , libsForQt5
 # Features available to override, the list of them is in featuresInfo. They
@@ -56,11 +57,13 @@ let
         pkg-config
         orc
       ];
+      # when gr-qtgui is disabled, icu needs to be included, otherwise
+      # building with boost 1.7x fails
       runtime = [
         boost
         log4cpp
         mpir
-      ];
+      ] ++ lib.optionals (!(hasFeature "gr-qtgui" features)) [ icu ];
       pythonNative = with python.pkgs; [
         Mako
         six
@@ -266,6 +269,12 @@ let
       url = "https://github.com/gnuradio/gnuradio/commit/dbc8ad7e7361fddc7b1dbc267c07a776a3f9664b.diff";
       sha256 = "tQcCpcUbJv3yqAX8rSHN/pAuBq4ueEvoVo7sNzZGvf4=";
     })
+    # Needed to use boost 1.7x
+    # https://github.com/gnuradio/gnuradio/issues/3720
+    (fetchpatch {
+      url = "https://github.com/gnuradio/gnuradio/commit/cbcb968358fad56f3646619b258f18b0e6693a07.diff";
+      sha256 = "1ajf4797f869lqv436xw61s29qdbn7f01i0970kfxv3yahd34p9v";
+    })
   ];
 in
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce1c0412fe3..7257d9709b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22044,6 +22044,9 @@ in
   gnuradio = callPackage ../applications/radio/gnuradio/wrapper.nix {
     unwrapped = callPackage ../applications/radio/gnuradio {
       inherit (darwin.apple_sdk.frameworks) CoreAudio;
+      # boost17x is needed to build gnss-sdr with gnuradio 3.8
+      # https://github.com/boostorg/format/issues/67
+      boost = boost17x;
       python = python3;
     };
   };
```
