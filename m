From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhd: pill upstream fix for gcc-13
Date: Fri, 06 Oct 2023 09:49:18 +0000
Message-ID: <259354.patch.4e648d2fd3d8@nixpkgs.nixlore.dev>
In-Reply-To: <259354@nixpkgs.nixlore.dev>
References: <259354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259354/commits/4e648d2fd3d82d78cd5e1aeae93334eaa9235543
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `uhd` build fails as:

    $ nix build --impure --expr 'with import ./. {}; uhd.override { stdenv = gcc13Stdenv; }' -L

    uhd> In file included from /build/source/host/tests/compat_test.cpp:7:
    uhd> /build/source/host/lib/include/uhdlib/utils/compat_check.hpp:67:40: error: 'uint8_t' was not declared in this scope
    uhd>    67 | class compat_num16 : public compat_num<uint8_t, uint8_t>
    uhd>       |                                        ^~~~~~~
---
 pkgs/applications/radio/uhd/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/radio/uhd/default.nix b/pkgs/applications/radio/uhd/default.nix
index 23c0a7285868..f7810dc26524 100644
--- a/pkgs/applications/radio/uhd/default.nix
+++ b/pkgs/applications/radio/uhd/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchurl
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , pkg-config
 # See https://files.ettus.com/manual_archive/v3.15.0.0/html/page_build_guide.html for dependencies explanations
@@ -120,6 +121,14 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Disable tests that fail in the sandbox
     ./no-adapter-tests.patch
+
+    # Upstream for for gcc-13 support
+    # TODO: drop when update to 4.5.0.0 release.
+    (fetchpatch {
+      name = "gcc-13.patch";
+      url = "https://github.com/EttusResearch/uhd/commit/1a6b554c0e1905f238a8d7f6a13f2c90318cd8cf.patch";
+      hash = "sha256-BEuasep7pegxWFVZ/nhYTEv5POG6Kycs0NIXVxm03JM=";
+    })
   ];
 
   postPhases = [ "installFirmware" "removeInstalledTests" ]
