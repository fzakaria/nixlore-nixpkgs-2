From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libusb1: fixes for building for windows
Date: Sat, 28 May 2022 00:46:16 +0000
Message-ID: <175052.patch.d596e10a1ae5@nixpkgs.nixlore.dev>
In-Reply-To: <175052@nixpkgs.nixlore.dev>
References: <175052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175052/commits/d596e10a1ae5317f53ac6c1c81cb4aac184baf37
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build .#pkgsCross.mingwW64.libusb1`
---
 pkgs/development/libraries/libusb1/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libusb1/default.nix b/pkgs/development/libraries/libusb1/default.nix
index 326ee3028158..ba8070064d8b 100644
--- a/pkgs/development/libraries/libusb1/default.nix
+++ b/pkgs/development/libraries/libusb1/default.nix
@@ -31,6 +31,9 @@ stdenv.mkDerivation rec {
     lib.optional enableUdev udev ++
     lib.optionals stdenv.isDarwin [ libobjc IOKit Security ];
 
+  # Not providing the deps dir breaks the build on Windows.
+  dontAddDisableDepTrack = if stdenv.hostPlatform.isWindows then true else null;
+
   dontDisableStatic = withStatic;
 
   configureFlags =
