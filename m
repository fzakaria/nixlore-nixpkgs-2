From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.NetSSLeay: add macos patch and dep when stdenv.isDarwin
Date: Sun, 20 Mar 2022 04:12:10 +0000
Message-ID: <164933.patch.35ca96b1048d@nixpkgs.nixlore.dev>
In-Reply-To: <164933@nixpkgs.nixlore.dev>
References: <164933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164933/commits/35ca96b1048dbd401895a46568f70bf5f0732a7a
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only add macOS Monterey specific patch and zlib dependency
when stdenv.isDarwin.
---
 pkgs/top-level/perl-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3435eeee25e4..73ffe1a4d154 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -16685,8 +16685,8 @@ let
       url = "mirror://cpan/authors/id/C/CH/CHRISN/Net-SSLeay-1.88.tar.gz";
       sha256 = "1pfgh4h3szcpvqlcimc60pjbk9zwls99x5863sva0wc47i4dl010";
     };
-    patches = [ ../development/perl-modules/net-ssleay-1.88-macos-monterey.patch ];
-    buildInputs = [ pkgs.openssl pkgs.zlib ];
+    patches = lib.optional stdenv.isDarwin ../development/perl-modules/net-ssleay-1.88-macos-monterey.patch;
+    buildInputs = [ pkgs.openssl ] ++ lib.optional stdenv.isDarwin pkgs.zlib;
     doCheck = false; # Test performs network access.
     preConfigure = ''
       mkdir openssl
