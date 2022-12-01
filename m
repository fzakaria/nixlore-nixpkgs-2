From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss-plugin-auth-ldap: unstable-2022-10-31 -> unstable-2022-11-30
Date: Thu, 01 Dec 2022 14:02:19 +0000
Message-ID: <203930.patch.d7ea83612a28@nixpkgs.nixlore.dev>
In-Reply-To: <203930@nixpkgs.nixlore.dev>
References: <203930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203930/commits/d7ea83612a285d49fed792382330de61a9900c8e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hydrian/TTRSS-Auth-LDAP/compare/0cc2a21441f99eef8368cfe0fbdbb78126e28d61...582ade49fd433a30b403caa1d0689fca5f3c99e1
---
 .../tt-rss/plugin-auth-ldap/default.nix       | 24 +++----------------
 1 file changed, 3 insertions(+), 21 deletions(-)

diff --git a/pkgs/servers/tt-rss/plugin-auth-ldap/default.nix b/pkgs/servers/tt-rss/plugin-auth-ldap/default.nix
index c057880b05d5..f47156091a4b 100644
--- a/pkgs/servers/tt-rss/plugin-auth-ldap/default.nix
+++ b/pkgs/servers/tt-rss/plugin-auth-ldap/default.nix
@@ -2,33 +2,15 @@
 
 stdenv.mkDerivation rec {
   pname = "tt-rss-plugin-auth-ldap";
-  version = "unstable-2022-10-31";
+  version = "unstable-2022-11-30";
 
   src = fetchFromGitHub {
     owner = "hydrian";
     repo = "TTRSS-Auth-LDAP";
-    rev = "0cc2a21441f99eef8368cfe0fbdbb78126e28d61";
-    sha256 = "sha256-pJWyvRnC38Ov1awVLgFZfp8+haADPniP+/P/C74qpcA=";
+    rev = "582ade49fd433a30b403caa1d0689fca5f3c99e1";
+    sha256 = "sha256-favz/2KvWqvv8ehTv3gc7TBbFDjkrOmutChnyKPgces=";
   };
 
-  patches = [
-    # https://github.com/hydrian/TTRSS-Auth-LDAP/pull/47
-    (fetchpatch {
-      url = "https://github.com/hydrian/TTRSS-Auth-LDAP/commit/003ca55bbd6e0a87fb729383e51eb269d918313d.patch";
-      sha256 = "sha256-0YD33JPNOOPH2dpGwA/RbV3Kg4i2oKazBjP3hBcUIes=";
-    })
-    # https://github.com/hydrian/TTRSS-Auth-LDAP/pull/40
-    (fetchpatch {
-      url = "https://github.com/hydrian/TTRSS-Auth-LDAP/commit/557811efa15bab3b5044c98416f9e37264f11c9a.patch";
-      sha256 = "sha256-KtDY0J1OYNTLwK7834lI+2XL1N1FkOk5zhinGY90/4A=";
-    })
-    # https://github.com/hydrian/TTRSS-Auth-LDAP/pull/34
-    (fetchpatch {
-      url = "https://github.com/hydrian/TTRSS-Auth-LDAP/commit/b1a873f6a7d18231d2ac804d0146d6e048c8382c.patch";
-      sha256 = "sha256-t5bDQM97dGwr7tHSS9cSO7qApf2M8KNaIuIxbAjExrs=";
-    })
-  ];
-
   installPhase = ''
     install -D plugins/auth_ldap/init.php $out/auth_ldap/init.php
   '';
