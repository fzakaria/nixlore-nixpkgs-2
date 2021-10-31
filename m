From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] Add fetchSubmodules
Date: Sun, 31 Oct 2021 16:48:57 +0000
Message-ID: <144010.patch.cf28a0a735f7@nixpkgs.nixlore.dev>
In-Reply-To: <144010@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010/commits/cf28a0a735f775f1b8d22d17c6c4de19acc39b35
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NFD uses websocket++ 0.8.1-hotfix in their stable release so that it can be built with boost 175.
ndn-cxx is built with boost 169 in nixpkgs, although it could use the newest version, so I'm matching the same version.
---
 pkgs/servers/nfd/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
index 4cceb17fa9f9..ba3716bfd204 100644
--- a/pkgs/servers/nfd/default.nix
+++ b/pkgs/servers/nfd/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     repo = lib.toUpper pname;
     rev = "${lib.toUpper pname}-${version}";
     sha256 = "1l9bchj8c68r6qw4vr1kc96jgxl0vpqa2vjkvy1xmhz92sivr6gi";
+    fetchSubmodules = withWebSocket; # uses websocket++ 0.8.1-hotfix, nixpkgs contains old version 0.8.1
   };
 
   nativeBuildInputs = [ wafHook doxygen pkg-config (python3.withPackages pythonPackages) ];
@@ -41,7 +42,7 @@ stdenv.mkDerivation rec {
     homepage = "http://named-data.net/";
     description = "Named Data Neworking (NDN) Forwarding Daemon";
     license = licenses.gpl3;
-    platforms = lib.platforms.unix;
+    platforms = platforms.unix;
     maintainers = [ maintainers.bertof ];
   };
 }
