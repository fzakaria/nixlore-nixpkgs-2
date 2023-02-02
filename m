From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stunnel: Multiple outputs, parallel building
Date: Thu, 02 Feb 2023 16:19:18 +0000
Message-ID: <214210.patch.1a41a44328b0@nixpkgs.nixlore.dev>
In-Reply-To: <214210@nixpkgs.nixlore.dev>
References: <214210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214210/commits/1a41a44328b08286dcd1d1d93ab9bc4b41d1e1d7
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/stunnel/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/networking/stunnel/default.nix b/pkgs/tools/networking/stunnel/default.nix
index ee408e7c2373..4be019c5fa07 100644
--- a/pkgs/tools/networking/stunnel/default.nix
+++ b/pkgs/tools/networking/stunnel/default.nix
@@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
   pname = "stunnel";
   version = "5.67";
 
+  outputs = [ "out" "doc" "man" ];
+
   src = fetchurl {
     url    = "https://www.stunnel.org/archive/${lib.versions.major version}.x/${pname}-${version}.tar.gz";
     sha256 = "3086939ee6407516c59b0ba3fbf555338f9d52f459bcab6337c0f00e91ea8456";
@@ -15,6 +17,8 @@ stdenv.mkDerivation rec {
     # not the output of `nix-prefetch-url`
   };
 
+  enableParallelBuilding = true;
+
   buildInputs = [
     openssl
   ] ++ lib.optionals systemdSupport [
