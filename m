From: "Janik H" <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] asterisk: add sub-package with ldap support
Date: Sun, 12 Mar 2023 20:50:20 +0000
Message-ID: <220892.patch.3266f88f3dd3@nixpkgs.nixlore.dev>
In-Reply-To: <220892@nixpkgs.nixlore.dev>
References: <220892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220892/commits/3266f88f3dd3bcfca231ddc6c95a5da702792756
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/asterisk/default.nix | 8 ++++++--
 pkgs/top-level/all-packages.nix   | 2 ++
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
index 3b345e994e30..b8e856b24164 100644
--- a/pkgs/servers/asterisk/default.nix
+++ b/pkgs/servers/asterisk/default.nix
@@ -6,6 +6,7 @@
   autoconf, libtool, automake, fetchpatch,
   python39, writeScript,
   withOpus ? true,
+  ldapSupport ? false, openldap
 }:
 
 let
@@ -29,13 +30,16 @@ let
   ];
   common = {version, sha256, externals}: stdenv.mkDerivation {
     inherit version;
-    pname = "asterisk";
+    pname = "asterisk"
+    + lib.optionalString ldapSupport "-ldap";
+
 
     buildInputs = [ jansson libedit libxml2 libxslt ncurses openssl sqlite
                     dmidecode libuuid newt
                     lua speex
                     srtp wget curl iksemel ]
-                  ++ lib.optionals withOpus [ libopus opusfile libogg ];
+                  ++ lib.optionals withOpus [ libopus opusfile libogg ]
+                  ++ lib.optionals ldapSupport [ openldap ];
     nativeBuildInputs = [ util-linux pkg-config autoconf libtool automake ];
 
     patches = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36577abfc3cd..8b1f1df949f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24550,6 +24550,8 @@ with pkgs;
 
   asterisk-module-sccp = callPackage ../servers/asterisk/sccp { };
 
+  asterisk-ldap = lowPrio (asterisk.override { ldapSupport = true; });
+
   sabnzbd = callPackage ../servers/sabnzbd { };
 
   baserow = callPackage ../servers/baserow { };
