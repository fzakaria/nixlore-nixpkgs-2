From: "embr" <git@liclac.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] bozohttpd: use bmake flags instead of a custom installPhase
Date: Sun, 23 May 2021 22:54:10 +0000
Message-ID: <124210.patch.28508dce6a7e@nixpkgs.nixlore.dev>
In-Reply-To: <124210@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210/commits/28508dce6a7e192339caacdb9dc7dd3d3e2e408c
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/bozohttpd/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/servers/http/bozohttpd/default.nix b/pkgs/servers/http/bozohttpd/default.nix
index 12aa438cf122..0e97910e6f11 100644
--- a/pkgs/servers/http/bozohttpd/default.nix
+++ b/pkgs/servers/http/bozohttpd/default.nix
@@ -59,17 +59,12 @@ stdenv.mkDerivation rec {
   _LDADD = [ "-lcrypt" "-lm" ]
     ++ optional (luaSupport) "-llua"
     ++ optionals (sslSupport) [ "-lssl" "-lcrypto" ];
-  makeFlags = [ "LDADD=$(_LDADD)" ];
+  makeFlags = [ "LDADD=$(_LDADD)" "prefix=$(out)" "MANDIR=$(out)/share/man" "BINOWN=" ];
 
   doCheck = true;
   checkInputs = [ inetutils wget ];
   checkFlags = [ "-dx" "VERBOSE=yes" ] ++ optional (!cgiSupport) "CGITESTS=";
 
-  installPhase = ''
-    install -m755 -Dt $out/bin bozohttpd
-    install -m644 -Dt $out/share/man/man8 bozohttpd.8
-  '';
-
   meta = with lib; {
     description = "Bozotic HTTP server; small and secure";
     longDescription = ''
