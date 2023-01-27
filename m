From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: run `make install` with -j$NIX_BUILD_CORES
Date: Fri, 27 Jan 2023 08:04:23 +0000
Message-ID: <212918.patch.2268e0dc5782@nixpkgs.nixlore.dev>
In-Reply-To: <212918@nixpkgs.nixlore.dev>
References: <212918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212918/commits/2268e0dc5782cf687a4c3ab64352222a617ce527
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssl3 runs `pod2man` as part of `make install`, which means that
the installPhase takes longer than the buildPhase without this.
---
 pkgs/development/libraries/openssl/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 4c322997963a..341e58b30679 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -154,6 +154,12 @@ let
 
     enableParallelBuilding = true;
 
+    # openssl3 runs `pod2man` as part of `make install`, which means that the
+    # installPhase takes longer than the buildPhase without this:
+    preInstall = ''
+      installFlagsArray+=("-j$NIX_BUILD_CORES")
+    '';
+
     postInstall =
     (if static then ''
       # OPENSSLDIR has a reference to self
