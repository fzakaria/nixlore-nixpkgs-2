From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freerdp: disable man pages if cross compiling
Date: Sat, 08 Apr 2023 21:09:26 +0000
Message-ID: <225342.patch.c1f183800f1d@nixpkgs.nixlore.dev>
In-Reply-To: <225342@nixpkgs.nixlore.dev>
References: <225342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225342/commits/c1f183800f1d5107f85d01987c36910990fe588a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manpage generator attempts to execute `hostPlatform` binaries.
---
 pkgs/applications/networking/remote/freerdp/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/remote/freerdp/default.nix b/pkgs/applications/networking/remote/freerdp/default.nix
index 577c637dab6b..f586f4f3e9e9 100644
--- a/pkgs/applications/networking/remote/freerdp/default.nix
+++ b/pkgs/applications/networking/remote/freerdp/default.nix
@@ -50,6 +50,9 @@
 , CoreMedia
 , withUnfree ? false
 
+# tries to compile and run generate_argument_docbook.c
+, withManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform
+
 , buildPackages
 }:
 
@@ -175,6 +178,7 @@ stdenv.mkDerivation rec {
     WITH_JPEG = (libjpeg_turbo != null);
     WITH_OPENH264 = (openh264 != null);
     WITH_OSS = false;
+    WITH_MANPAGES = withManPages;
     WITH_PCSC = (pcsclite != null);
     WITH_PULSE = (libpulseaudio != null);
     WITH_SERVER = buildServer;
