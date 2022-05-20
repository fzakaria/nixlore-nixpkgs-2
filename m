From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsuspender: 1.1 -> 1.3
Date: Fri, 20 May 2022 14:25:39 +0000
Message-ID: <173774.patch.f963b7f10769@nixpkgs.nixlore.dev>
In-Reply-To: <173774@nixpkgs.nixlore.dev>
References: <173774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173774/commits/f963b7f107698386be154daffd06e9d3828acf6f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among other things fixes build failure on gcc-10:

    ld: CMakeFiles/xsuspender.dir/xsuspender.c.o:(.bss+0x8): multiple definition of
      `queued_entries'; CMakeFiles/xsuspender.dir/config.c.o:(.bss+0x8): first defined here
---
 pkgs/applications/misc/xsuspender/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/xsuspender/default.nix b/pkgs/applications/misc/xsuspender/default.nix
index c09c9329aab3..d6790759bab4 100644
--- a/pkgs/applications/misc/xsuspender/default.nix
+++ b/pkgs/applications/misc/xsuspender/default.nix
@@ -5,13 +5,13 @@ with lib;
 
 stdenv.mkDerivation rec {
   pname = "xsuspender";
-  version = "1.1";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "kernc";
     repo = "xsuspender";
     rev = version;
-    sha256 = "03lbga68dxg89d227sdwk1f5xj4r1pmj0qh2kasi2cqh8ll7qv4b";
+    sha256 = "1c6ab1s9bbkjbmcfv2mny273r66dlz7sgxsmzfwi0fm2vcb2lwim";
   };
 
   outputs = [ "out" "man" "doc" ];
