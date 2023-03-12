From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] pjsip: remove LD export
Date: Sun, 12 Mar 2023 19:41:33 +0000
Message-ID: <220884.patch.5d98b5c60023@nixpkgs.nixlore.dev>
In-Reply-To: <220884@nixpkgs.nixlore.dev>
References: <220884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220884/commits/5d98b5c600238205217e8930a820835e4ba45c29
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/pjsip/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
index da84185c4a4f..3b5c5af73b25 100644
--- a/pkgs/applications/networking/pjsip/default.nix
+++ b/pkgs/applications/networking/pjsip/default.nix
@@ -55,10 +55,6 @@ stdenv.mkDerivation rec {
     make -C pjsip-apps/src/swig/python
   '';
 
-  preConfigure = ''
-    export LD=$CC
-  '';
-
   configureFlags = [ "--enable-shared" ]
     # darwin-ssl is a deprecated SSL library that requires
     # a more recent version of Apple SDK 10 which is not in nixpkgs.
