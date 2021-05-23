From: "embr" <git@liclac.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] bozohttpd: remove unnecessary checkFlags
Date: Sun, 23 May 2021 22:54:11 +0000
Message-ID: <124210.patch.77acedc33b2a@nixpkgs.nixlore.dev>
In-Reply-To: <124210@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210/commits/77acedc33b2a90f9eab71a4582e655ea5c840869
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/bozohttpd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/bozohttpd/default.nix b/pkgs/servers/http/bozohttpd/default.nix
index 0e97910e6f11..e934f86f2c17 100644
--- a/pkgs/servers/http/bozohttpd/default.nix
+++ b/pkgs/servers/http/bozohttpd/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
   checkInputs = [ inetutils wget ];
-  checkFlags = [ "-dx" "VERBOSE=yes" ] ++ optional (!cgiSupport) "CGITESTS=";
+  checkFlags = optional (!cgiSupport) "CGITESTS=";
 
   meta = with lib; {
     description = "Bozotic HTTP server; small and secure";
