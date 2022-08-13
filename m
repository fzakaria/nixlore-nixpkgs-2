From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] althttpd: unstable-2022-01-10 -> unstable-2022-08-12, fix cross compilation
Date: Sat, 13 Aug 2022 12:00:06 +0000
Message-ID: <186430.patch.41bf82e71ba6@nixpkgs.nixlore.dev>
In-Reply-To: <186430@nixpkgs.nixlore.dev>
References: <186430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186430/commits/41bf82e71ba681ec4ef805a3f2aa51a6f4004779
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/althttpd/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/althttpd/default.nix b/pkgs/servers/althttpd/default.nix
index 34b6f6fb5b7b..1f3271be6ab1 100644
--- a/pkgs/servers/althttpd/default.nix
+++ b/pkgs/servers/althttpd/default.nix
@@ -2,16 +2,18 @@
 
 stdenv.mkDerivation rec {
   pname = "althttpd";
-  version = "unstable-2022-01-10";
+  version = "unstable-2022-08-12";
 
   src = fetchfossil {
     url = "https://sqlite.org/althttpd/";
-    rev = "83196564d05f33c3";
-    sha256 = "sha256-z/XMVnDihcO56kJaXIJGUUdnz8mR5jlySrLZX1tkV5c=";
+    rev = "823a1d985d4bacaa";
+    sha256 = "sha256-yfVsOfqtHw9ftnK5B4RWeRR/ygfsTEDm7fFSaVxsCas=";
   };
 
   buildInputs = [ openssl ];
 
+  makeFlags = [ "CC:=$(CC)" ];
+
   installPhase = ''
     install -Dm755 -t $out/bin althttpd
   '';
