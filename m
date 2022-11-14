From: "Ivan Babrou" <github@ivan.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwsgi: fix darwin build from missing zlib and expat
Date: Mon, 14 Nov 2022 19:23:40 +0000
Message-ID: <201224.patch.946f0a112c1a@nixpkgs.nixlore.dev>
In-Reply-To: <201224@nixpkgs.nixlore.dev>
References: <201224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201224/commits/946f0a112c1a9ceba4a10d244ba8f59b0d73771d
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/uwsgi/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
index 2dc2c3230a82..40ed3819c207 100644
--- a/pkgs/servers/uwsgi/default.nix
+++ b/pkgs/servers/uwsgi/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, nixosTests, lib, fetchurl, pkg-config, jansson, pcre, libxcrypt
+{ stdenv, nixosTests, lib, fetchurl, pkg-config, jansson, pcre, libxcrypt, zlib, expat
 # plugins: list of strings, eg. [ "python2" "python3" ]
 , plugins ? []
 , pam, withPAM ? stdenv.isLinux
@@ -79,6 +79,7 @@ stdenv.mkDerivation rec {
               ++ lib.optional withSystemd systemd
               ++ lib.optional withCap libcap
               ++ lib.concatMap (x: x.inputs) needed
+              ++ lib.optionals stdenv.isDarwin [ zlib expat ]
               ;
 
   basePlugins =  lib.concatStringsSep ","
