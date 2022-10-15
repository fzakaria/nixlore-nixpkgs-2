From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeswitch: Fix build error
Date: Sat, 15 Oct 2022 08:47:52 +0000
Message-ID: <196106.patch.66e79da5942d@nixpkgs.nixlore.dev>
In-Reply-To: <196106@nixpkgs.nixlore.dev>
References: <196106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196106/commits/66e79da5942d798239dffe90f703d33072b7317d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 58ba28355501849635bc5d41c11bc07f55a3f9ab)
---
 pkgs/servers/sip/freeswitch/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sip/freeswitch/default.nix b/pkgs/servers/sip/freeswitch/default.nix
index c6c594ecaec8..66c294f5d4a8 100644
--- a/pkgs/servers/sip/freeswitch/default.nix
+++ b/pkgs/servers/sip/freeswitch/default.nix
@@ -125,6 +125,10 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = "-Wno-error";
 
+  # Using c++14 because of build error
+  # gsm_at.h:94:32: error: ISO C++17 does not allow dynamic exception specifications
+  CXXFLAGS = "-std=c++14";
+
   CFLAGS = "-D_ANSI_SOURCE";
 
   hardeningDisable = [ "format" ];
