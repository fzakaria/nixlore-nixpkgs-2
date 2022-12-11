From: "Elia Argentieri" <elia@elinvention.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "[Backport release-22.11] miniupnpc: use cmake for build"
Date: Sun, 11 Dec 2022 17:00:38 +0000
Message-ID: <205651.patch.41786f22be87@nixpkgs.nixlore.dev>
In-Reply-To: <205651@nixpkgs.nixlore.dev>
References: <205651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205651/commits/41786f22be87e93dfe48c0b381b7674a292c9e8d
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/bitcoin/default.nix | 4 ++++
 pkgs/tools/networking/miniupnpc/default.nix       | 5 +++--
 pkgs/top-level/all-packages.nix                   | 4 +++-
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
index 4f0e8215f5e6..04695b724511 100644
--- a/pkgs/applications/blockchains/bitcoin/default.nix
+++ b/pkgs/applications/blockchains/bitcoin/default.nix
@@ -72,6 +72,10 @@ stdenv.mkDerivation rec {
     "--with-qt-bindir=${qtbase.dev}/bin:${qttools.dev}/bin"
   ];
 
+  # fix "Killed: 9  test/test_bitcoin"
+  # https://github.com/NixOS/nixpkgs/issues/179474
+  hardeningDisable = lib.optionals (stdenv.isAarch64 && stdenv.isDarwin) [ "fortify" "stackprotector" ];
+
   checkInputs = [ python3 ];
 
   doCheck = true;
diff --git a/pkgs/tools/networking/miniupnpc/default.nix b/pkgs/tools/networking/miniupnpc/default.nix
index 74406f2947da..e3a97d1b4a6d 100644
--- a/pkgs/tools/networking/miniupnpc/default.nix
+++ b/pkgs/tools/networking/miniupnpc/default.nix
@@ -1,7 +1,8 @@
 { lib
 , stdenv
 , fetchurl
-, cmake
+, which
+, cctools
 }:
 
 stdenv.mkDerivation rec {
@@ -13,7 +14,7 @@ stdenv.mkDerivation rec {
     sha256 = "0jrc84lkc7xb53rb8dbswxrxj21ndj1iiclmk3r9wkp6xm55w6j8";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = lib.optionals stdenv.isDarwin [ which cctools ];
 
   patches = lib.optional stdenv.isFreeBSD ./freebsd.patch;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2dc1002b123..7b4a652acbf5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9312,7 +9312,9 @@ with pkgs;
 
   minissdpd = callPackage ../tools/networking/minissdpd { };
 
-  miniupnpc = callPackage ../tools/networking/miniupnpc { };
+  miniupnpc = callPackage ../tools/networking/miniupnpc {
+    inherit (darwin) cctools;
+  };
 
   miniupnpd = callPackage ../tools/networking/miniupnpd { };
 
