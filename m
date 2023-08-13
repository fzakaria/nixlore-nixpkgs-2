From: "Douglas Vought" <doug@vought.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] freeswitch: add required build inputs spandsp3 and curl are both required to build FreeSWITCH even when the modules that require them are not included in the `modules` attribute.
Date: Sun, 13 Aug 2023 05:28:37 +0000
Message-ID: <248834.patch.fe6ab381872f@nixpkgs.nixlore.dev>
In-Reply-To: <248834@nixpkgs.nixlore.dev>
References: <248834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248834/commits/fe6ab381872fb281bb033b532884623da77ba5cc
X-GitHub-Login: voughtdq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sip/freeswitch/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/sip/freeswitch/default.nix b/pkgs/servers/sip/freeswitch/default.nix
index e1f006688f26..e9ca675347ea 100644
--- a/pkgs/servers/sip/freeswitch/default.nix
+++ b/pkgs/servers/sip/freeswitch/default.nix
@@ -2,6 +2,7 @@
 , ncurses, gnutls, readline
 , openssl, perl, sqlite, libjpeg, speex, pcre, libuuid
 , ldns, libedit, yasm, which, libsndfile, libtiff, libxcrypt
+, spandsp3, curl
 
 , callPackage
 
@@ -119,6 +120,7 @@ stdenv.mkDerivation rec {
     sqlite pcre speex ldns libedit
     libsndfile libtiff
     libuuid libxcrypt
+    spandsp3 curl
   ]
   ++ lib.unique (lib.concatMap (mod: mod.inputs) enabledModules)
   ++ lib.optionals stdenv.isDarwin [ SystemConfiguration ];
