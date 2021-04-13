From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/27] meson64-tools: Also prefix binary names with `meson-64`
Date: Tue, 13 Apr 2021 21:46:54 +0000
Message-ID: <119371.patch.27af137d7f87@nixpkgs.nixlore.dev>
In-Reply-To: <119371@nixpkgs.nixlore.dev>
References: <119371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119371/commits/27af137d7f87f4250775ad4d4457aa51ac05646b
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise I fear the generic names may be shadowed by something else in
the environment.
---
 pkgs/misc/meson64-tools/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/misc/meson64-tools/default.nix b/pkgs/misc/meson64-tools/default.nix
index 505e6dbebb21..5aa5224efa5e 100644
--- a/pkgs/misc/meson64-tools/default.nix
+++ b/pkgs/misc/meson64-tools/default.nix
@@ -19,6 +19,16 @@ stdenv.mkDerivation rec {
     substituteInPlace mbedtls/tests/Makefile --replace "python2" "python"
   '';
 
+  # Also prefix tool names since some names are really generic (e.g. `pkg`).
+  # Otherwise something could shadow those generic names in other builds.
+  postInstall = ''
+    (cd $out/bin
+      for bin in *; do
+        ln -s $bin meson64-$bin
+      done
+    )
+  '';
+
   makeFlags = [ "PREFIX=$(out)/bin" ];
 
   meta = with lib; {
