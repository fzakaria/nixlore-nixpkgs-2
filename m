From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] zlib: Add tests.pkg-configPackages
Date: Mon, 23 Jan 2023 17:17:20 +0000
Message-ID: <212282.patch.b576b17fb00a@nixpkgs.nixlore.dev>
In-Reply-To: <212282@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282/commits/b576b17fb00af05968a0ccaddf7ee63857d8d5e2
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zlib/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 52654b6541e3..0aa37c86b795 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -8,6 +8,7 @@
 # the `.pc` file lists only the main output's lib dir.
 # If false, and if `{ static = true; }`, the .a stays in the main output.
 , splitStaticOutput ? shared && static
+, tests
 }:
 
 # Without either the build will actually still succeed because the build
@@ -125,6 +126,14 @@ stdenv.mkDerivation rec {
     "SHARED_MODE=1"
   ];
 
+  passthru = {
+    tests = {
+      # NB: this may test a different variant of zlib than the package that
+      #     carries this `tests` attribute, due to overriding.
+      pkg-configPackages = tests.pkg-configPackages.zlib;
+    };
+  };
+
   meta = with lib; {
     homepage = "https://zlib.net";
     description = "Lossless data-compression library";
