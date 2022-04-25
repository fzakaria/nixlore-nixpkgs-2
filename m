From: "Jeff Hutchison" <jeff@jeffhutchison.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nut: fix compile error
Date: Mon, 25 Apr 2022 21:01:47 +0000
Message-ID: <170322.patch.7e66d64ed57d@nixpkgs.nixlore.dev>
In-Reply-To: <170322@nixpkgs.nixlore.dev>
References: <170322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170322/commits/7e66d64ed57d3446d5fc33983e86cfa13c717ae9
X-GitHub-Login: jhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compile was failing with: ISO C++17 does not allow dynamic exception specifications

Installed and tested on x86_64-linux.
---
 pkgs/applications/misc/nut/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/nut/default.nix b/pkgs/applications/misc/nut/default.nix
index 41f46ff1c003..e0e196ac1432 100644
--- a/pkgs/applications/misc/nut/default.nix
+++ b/pkgs/applications/misc/nut/default.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  NIX_CFLAGS_COMPILE = [ "-std=c++14" ];
+
   postInstall = ''
     wrapProgram $out/bin/nut-scanner --prefix LD_LIBRARY_PATH : \
       "$out/lib:${neon}/lib:${libusb-compat-0_1.out}/lib:${avahi}/lib:${freeipmi}/lib"
