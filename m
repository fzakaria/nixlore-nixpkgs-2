From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/73] stdenv-bootstrap: force using new libc from stage2
Date: Tue, 10 Aug 2021 21:38:49 +0000
Message-ID: <133431.patch.7459a4021cb3@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431/commits/7459a4021cb33d71598f0cbf8c798f9168638d3f
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix is needed to work around linker-errors such as

    undefined reference to `__libc_csu_fini'

which I got in almost every derivation which is part of stage2. The
reasoning behind this is that the startup-code was simplified[1] and
thus `__libc_csu_fini` doesn't exist anymore.

A workable solution is to use a newer libc which properly links in
stage3. And actually this seems expected given the rationale for stage3:

    # Construct a third stdenv identical to the 2nd, except that this
    # one uses the rebuilt Glibc from stage2.  It still uses the recent
    # binutils and rest of the bootstrap tools, including GCC.

So this patch basically overrides the libraries inside `gcc-unwrapped` -
which is basically the bootstrap tools and thus also contains the libc
used in stage3 - with the shared objects from the freshly built libc
from stage2.

[1] https://sourceware.org/pipermail/libc-alpha/2021-March/123079.html
---
 pkgs/stdenv/linux/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index d2c28b97ff93..e20ea9e16860 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -230,7 +230,7 @@ in
     overrides = self: super: {
       inherit (prevStage)
         ccWrapperStdenv
-        gcc-unwrapped coreutils gnugrep
+        coreutils gnugrep
         perl gnum4 bison;
       dejagnu = super.dejagnu.overrideAttrs (a: { doCheck = false; } );
 
@@ -254,6 +254,19 @@ in
         '';
       });
 
+      gcc-unwrapped = self.stdenvNoCC.mkDerivation {
+        inherit (prevStage.gcc-unwrapped) name;
+        dontUnpack = true;
+        dontBuild = true;
+        installPhase = ''
+          mkdir -p $out
+          cp -ar ${prevStage.gcc-unwrapped}/* $out/
+          chmod -R a+w $out/
+          cp -a ${getLibc self}/lib/* $out/lib/
+          chmod -R a-w $out/
+        '';
+      };
+
       # This also contains the full, dynamically linked, final Glibc.
       binutils = prevStage.binutils.override {
         # Rewrap the binutils with the new glibc, so both the next
