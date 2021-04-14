From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tengine: Add passthru.tests
Date: Wed, 14 Apr 2021 14:21:40 +0000
Message-ID: <119427.patch.4aab79918e8b@nixpkgs.nixlore.dev>
In-Reply-To: <119427@nixpkgs.nixlore.dev>
References: <119427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119427/commits/4aab79918e8bd911a2ba859113b0e6e3b9f3e923
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/tengine/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/tengine/default.nix b/pkgs/servers/http/tengine/default.nix
index db01edec3158..d7c8ea226feb 100644
--- a/pkgs/servers/http/tengine/default.nix
+++ b/pkgs/servers/http/tengine/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, openssl, zlib, pcre, libxml2, libxslt
-, substituteAll, gd, geoip, gperftools, jemalloc
+, substituteAll, gd, geoip, gperftools, jemalloc, nixosTests
 , withDebug ? false
 , withMail ? false
 , withStream ? false
@@ -113,6 +113,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     inherit modules;
+    tests = nixosTests.nginx-variants.tengine;
   };
 
   meta = {
