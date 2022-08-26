From: "Ryan Lahfa" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charybdis: support ziplinks by default
Date: Fri, 26 Aug 2022 14:53:25 +0000
Message-ID: <188403.patch.7338ae5364c3@nixpkgs.nixlore.dev>
In-Reply-To: <188403@nixpkgs.nixlore.dev>
References: <188403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188403/commits/7338ae5364c3b9cb75de9a9b0442692f5525cb06
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Support ziplinks by providing zlib in the context.
- Add myself as a maintainer as I run a small IRC server for a community using Charybdis and build a complicated module on the top of it.
---
 pkgs/servers/irc/charybdis/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/irc/charybdis/default.nix b/pkgs/servers/irc/charybdis/default.nix
index 37d5b299837d..b1bbfa52901d 100644
--- a/pkgs/servers/irc/charybdis/default.nix
+++ b/pkgs/servers/irc/charybdis/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, bison, flex, openssl, gnutls }:
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, bison, flex, openssl, gnutls, zlib }:
 
 stdenv.mkDerivation rec {
   pname = "charybdis";
@@ -26,13 +26,13 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [ autoreconfHook bison flex ];
-  buildInputs = [ openssl gnutls ];
+  buildInputs = [ openssl gnutls zlib ];
 
   meta = with lib; {
     description = "IRCv3 server designed to be highly scalable";
     homepage    = "https://github.com/charybdis-ircd/charybdis";
     license     = licenses.gpl2;
-    maintainers = with maintainers; [ lassulus ];
+    maintainers = with maintainers; [ lassulus raitobezarius ];
     platforms   = platforms.unix;
   };
 
