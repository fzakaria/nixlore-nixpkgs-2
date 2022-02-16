From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imapproxy: drop
Date: Wed, 16 Feb 2022 00:06:22 +0000
Message-ID: <160239.patch.275788b31c9b@nixpkgs.nixlore.dev>
In-Reply-To: <160239@nixpkgs.nixlore.dev>
References: <160239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160239/commits/275788b31c9b2afb4bcd7eefe97d69dd316df257
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/imapproxy/default.nix | 24 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 pkgs/top-level/all-packages.nix             |  4 ----
 3 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 pkgs/tools/networking/imapproxy/default.nix

diff --git a/pkgs/tools/networking/imapproxy/default.nix b/pkgs/tools/networking/imapproxy/default.nix
deleted file mode 100644
index ca0ce6f933fc..000000000000
--- a/pkgs/tools/networking/imapproxy/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{lib, stdenv, fetchurl, openssl, ncurses}:
-
-stdenv.mkDerivation rec {
-  pname = "imapproxy";
-  version = "1.2.7";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/squirrelmail/squirrelmail-imap_proxy-${version}.tar.bz2";
-    sha256 = "0j5fq755sxiz338ia93jrkiy64crv30g37pir5pxfys57q7d92nx";
-  };
-
-  buildInputs = [ openssl ncurses ];
-
-  patchPhase = ''
-    sed -i -e 's/-o \(root\|bin\) -g \(sys\|bin\)//' Makefile.in
-  '';
-
-  meta = {
-    homepage = "http://imapproxy.org/";
-    description = "It proxies IMAP transactions caching server connections";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index afce83f9c5e0..28e53a4b2657 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -479,6 +479,7 @@ mapAliases ({
   icedtea8_web = adoptopenjdk-icedtea-web; # Added 2019-08-21
   icedtea_web = adoptopenjdk-icedtea-web; # Added 2019-08-21
   idea = jetbrains; # Added 2017-04-03
+  imapproxy = throw "imapproxy has been removed because it did not support a supported openssl version"; # added 2021-12-15
   imagemagick7Big = imagemagickBig; # Added 2021-02-22
   imagemagick7 = imagemagick; # Added 2021-02-22
   imagemagick7_light = imagemagick_light; # Added 2021-02-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e6ff11c352a..ee750db2c101 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6605,10 +6605,6 @@ with pkgs;
 
   ike-scan = callPackage ../tools/security/ike-scan { };
 
-  imapproxy = callPackage ../tools/networking/imapproxy {
-    openssl = openssl_1_0_2;
-  };
-
   imapsync = callPackage ../tools/networking/imapsync { };
 
   imgur-screenshot = callPackage ../tools/graphics/imgur-screenshot { };
