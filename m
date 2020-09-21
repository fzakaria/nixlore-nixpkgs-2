From: "Corban Raun" <craun@instructure.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add patch to goaccess to it will build on darwin
Date: Mon, 21 Sep 2020 23:39:50 +0000
Message-ID: <98431.patch.4092bb49ad45@nixpkgs.nixlore.dev>
In-Reply-To: <98431@nixpkgs.nixlore.dev>
References: <98431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98431/commits/4092bb49ad45ed10f2ac73f76873757325a1427e
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/goaccess/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/misc/goaccess/default.nix b/pkgs/tools/misc/goaccess/default.nix
index 1906c9d56656..3d409b7b0343 100644
--- a/pkgs/tools/misc/goaccess/default.nix
+++ b/pkgs/tools/misc/goaccess/default.nix
@@ -14,6 +14,15 @@ stdenv.mkDerivation rec {
     "--enable-utf8"
   ];
 
+  # Required for goaccess to build on OSX.
+  # Won't be required once goaccess cuts a new release
+  prePatch = if stdenv.hostPlatform.isDarwin
+  then ''
+    substituteInPlace src/parser.c \
+      --replace '#include <malloc.h>' ""
+  ''
+  else null;
+
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [
     libmaxminddb
