From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boinc: Make xss optional
Date: Sun, 27 Nov 2022 14:40:27 +0000
Message-ID: <203272.patch.64043070a5df@nixpkgs.nixlore.dev>
In-Reply-To: <203272@nixpkgs.nixlore.dev>
References: <203272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203272/commits/64043070a5dfa5455c4bab43458a075b9d72304b
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant: https://github.com/BOINC/boinc/issues/2256

BOINC tries to use libXScrnSaver to check if the system is idle. If not
properly set up, this will print a line to the log every second. If
you're not intending to use screensaver idle detection anyway, you can
work around this log spam by just removing the library dependency, which
will be detected by the configure script, dropping the relevant code.
---
 pkgs/applications/science/misc/boinc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/boinc/default.nix b/pkgs/applications/science/misc/boinc/default.nix
index 45209881f7a9..cbdbacc1b2b4 100644
--- a/pkgs/applications/science/misc/boinc/default.nix
+++ b/pkgs/applications/science/misc/boinc/default.nix
@@ -23,6 +23,7 @@
 , libX11
 , libxcb
 , headless ? false
+, xssIdleDetection ? true
 }:
 
 stdenv.mkDerivation rec {
@@ -52,12 +53,11 @@ stdenv.mkDerivation rec {
     libjpeg
     wxGTK32
     gtk3
-    libXScrnSaver
     libnotify
     libX11
     libxcb
     xcbutil
-  ];
+  ] ++ lib.optional xssIdleDetection libXScrnSaver;
 
   NIX_LDFLAGS = lib.optionalString (!headless) "-lX11";
 
