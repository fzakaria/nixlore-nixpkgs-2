From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/33] Update default.nix
Date: Wed, 18 May 2022 03:20:39 +0000
Message-ID: <173452.patch.4061f2bc8673@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/4061f2bc8673adc3a74cc954501a066cf1017b42
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/clojure/nbb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index c3db93f39275..b9427fad4c81 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation rec {
   installCheckPhase = ''
     [ $($out/bin/nbb -e '(+ 1 2)') = '3' ]
   '';
+  SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
   enableParallelBuilding = true;
 
