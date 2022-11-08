From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmtp: improve cross-compilation support
Date: Tue, 08 Nov 2022 19:54:37 +0000
Message-ID: <200248.patch.6a5aab566fa9@nixpkgs.nixlore.dev>
In-Reply-To: <200248@nixpkgs.nixlore.dev>
References: <200248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200248/commits/6a5aab566fa90e8e5e0833f78d0fb53ea14cbb74
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still doesn't build, but it gets further now.
Also added configurePlatforms explicitly, not strictly needed for cross,
but might help catch issues with cross earlier in some cases.
---
 pkgs/development/libraries/libmtp/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libmtp/default.nix b/pkgs/development/libraries/libmtp/default.nix
index e0c3e195b2da..4ca15f01a6d3 100644
--- a/pkgs/development/libraries/libmtp/default.nix
+++ b/pkgs/development/libraries/libmtp/default.nix
@@ -35,10 +35,12 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ libusb1 ];
 
-  preConfigure = "./autogen.sh";
+  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
 
   configureFlags = [ "--with-udev=${placeholder "out"}/lib/udev" ];
 
+  configurePlatforms = [ "build" "host" ];
+
   enableParallelBuilding = true;
 
   meta = with lib; {
