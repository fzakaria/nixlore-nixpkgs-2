From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgsStatic.openldap: fix build
Date: Wed, 31 May 2023 21:29:52 +0000
Message-ID: <235270.patch.a72b9bfbc68d@nixpkgs.nixlore.dev>
In-Reply-To: <235270@nixpkgs.nixlore.dev>
References: <235270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235270/commits/a72b9bfbc68d921e203723645a0e4b0790696751
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable systemd support for static build, since systemd does not build
statically and upstreamt ENOTABUG it.
---
 pkgs/development/libraries/openldap/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index 69c331698660..e1801b80c38b 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -11,6 +11,7 @@
 , libtool
 , openssl
 , systemdMinimal
+, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal
 , libxcrypt
 
 # passthru
@@ -48,10 +49,10 @@ stdenv.mkDerivation rec {
     libsodium
     libtool
     openssl
-  ] ++ lib.optionals (stdenv.isLinux) [
-    libxcrypt # causes linking issues on *-darwin
-    systemdMinimal
-  ];
+  ]
+  # causes linking issues on *-darwin
+  ++ lib.optional (stdenv.isLinux) libxcrypt
+  ++ lib.optional systemdSupport systemdMinimal;
 
   preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
     MACOSX_DEPLOYMENT_TARGET=10.16
