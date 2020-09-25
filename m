From: "Marcus Geiger" <git013@teufelsgraben.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix Openfortivpn on Darwin Part 2
Date: Fri, 25 Sep 2020 21:34:04 +0000
Message-ID: <98805.patch.24c781b64388@nixpkgs.nixlore.dev>
In-Reply-To: <98805@nixpkgs.nixlore.dev>
References: <98805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98805/commits/24c781b643886c6cbeb5a7c1b13e6f06914bae66
X-GitHub-Login: bwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix/pppd in not allowed on Darwin. In fact I used openfortivpn on my
Darwin machine using the system pppd with success (this is how
openfortivpn is designed how to work). This PR changes the pppd used
on Darwin to be the system pppd and sets up the configure arguments
accordingly.
---
 pkgs/tools/networking/openfortivpn/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
index 40fc9e906625..e7fd23fe2ecf 100644
--- a/pkgs/tools/networking/openfortivpn/default.nix
+++ b/pkgs/tools/networking/openfortivpn/default.nix
@@ -16,11 +16,13 @@ in stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
-  buildInputs = [ openssl ppp ];
+
+  buildInputs = (if pkgs.stdenv.isDarwin then [ openssl ] else [ openssl ppp ]);
 
   NIX_CFLAGS_COMPILE = "-Wno-error=unused-function";
 
-  configureFlags = [ "--with-pppd=${ppp}/bin/pppd" ];
+  configureFlags = (if pkgs.stdenv.isDarwin then [ "--with-pppd=/usr/sbin/pppd" ]
+                    else [ "--with-pppd=${ppp}/bin/pppd" ] );
 
   enableParallelBuilding = true;
 
