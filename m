From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eudev: remove glib from buildInputs
Date: Tue, 03 Jan 2023 07:45:03 +0000
Message-ID: <208853.patch.5ace5a33b9db@nixpkgs.nixlore.dev>
In-Reply-To: <208853@nixpkgs.nixlore.dev>
References: <208853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208853/commits/5ace5a33b9dbe2e9fbb97771574da6e06f99e292
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eudev does not depend on glib.  I grepped the source code for glib
and found no references to it.
---
 pkgs/os-specific/linux/eudev/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/eudev/default.nix b/pkgs/os-specific/linux/eudev/default.nix
index 7807f475e9b1..0dd69784516a 100644
--- a/pkgs/os-specific/linux/eudev/default.nix
+++ b/pkgs/os-specific/linux/eudev/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , fetchFromGitHub
 , autoreconfHook
-, glib
 , gperf
 , kmod
 , pkg-config
@@ -27,7 +26,6 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    glib
     kmod
     util-linux
   ];
