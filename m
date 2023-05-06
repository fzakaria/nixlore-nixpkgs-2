From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: fix installCheck on darwin
Date: Sat, 06 May 2023 14:28:03 +0000
Message-ID: <230348.patch.dd4c9eec90fd@nixpkgs.nixlore.dev>
In-Reply-To: <230348@nixpkgs.nixlore.dev>
References: <230348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230348/commits/dd4c9eec90fdbe392f55b8698560818ebb10b3a3
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these days it wants `sysctl`
---
 pkgs/applications/version-management/git/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index e3dd18e80c26..e037dfc51c61 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -19,6 +19,7 @@
 , pkg-config, glib, libsecret
 , gzip # needed at runtime by gitweb.cgi
 , withSsh ? false
+, sysctl
 , doInstallCheck ? !stdenv.isDarwin  # extremely slow on darwin
 , tests
 }:
@@ -294,6 +295,8 @@ stdenv.mkDerivation (finalAttrs: {
     "PERL_PATH=${buildPackages.perl}/bin/perl"
   ];
 
+  nativeInstallCheckInputs = lib.optional stdenv.isDarwin sysctl;
+
   preInstallCheck = ''
     installCheckFlagsArray+=(
       GIT_PROVE_OPTS="--jobs $NIX_BUILD_CORES --failures --state=failed,save"
