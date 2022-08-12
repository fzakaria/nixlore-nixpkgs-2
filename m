From: "Eric Wolf" <1983821+typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Apply suggestions from code review
Date: Fri, 12 Aug 2022 12:11:44 +0000
Message-ID: <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
In-Reply-To: <186276@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276/commits/5287f1446fbb227f75f75c2ac5df59c9cd7ca4e6
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typos, Whitespace and Stuff. Will fixup the relevants commits later, so this commit vanishes.

Co-authored-by: Mario Rodas <marsam@users.noreply.github.com>
---
 .../tools/rust/cargo-pgx/buildPgxExtension.nix        | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix b/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
index 244122453cff..4b4f7f9d7486 100644
--- a/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
+++ b/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
@@ -42,7 +42,7 @@
 # Additional arguments are:
 #   - `postgresql` postgresql package of the version of postgresql this extension should be build for.
 #                  Needs to be the build platform variant.
-#   - `useFakeRustfmt` Wether to use a noop fake command as rustfmt. cargo-pgx tries to call rustfmt.
+#   - `useFakeRustfmt` Whether to use a noop fake command as rustfmt. cargo-pgx tries to call rustfmt.
 #                      If the generated rust bindings aren't needed to use the extension, its a
 #                      unnecessary and heavy dependency. If you set this to true, you also
 #                      have to add `rustfmt` to `nativeBuildInputs`.
@@ -106,7 +106,6 @@ let
     nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
       cargo-pgx
       postgresql
-      rustPlatform.rust.rustc
       pkg-config
       rustPlatform.bindgenHook
     ] ++ lib.optionals useFakeRustfmt [ fakeRustfmt ];
@@ -121,10 +120,10 @@ let
       NIX_PGLIBDIR="${postgresql}/lib" \
       PGX_BUILD_FLAGS="--frozen -j $NIX_BUILD_CORES ${builtins.concatStringsSep " " cargoBuildFlags}" \
       cargo-pgx pgx package \
-      --pg-config ${postgresql}/bin/pg_config \
-      ${maybeDebugFlag} \
-      --features "${builtins.concatStringsSep " " buildFeatures}" \
-      --out-dir "$out"
+        --pg-config ${postgresql}/bin/pg_config \
+        ${maybeDebugFlag} \
+        --features "${builtins.concatStringsSep " " buildFeatures}" \
+        --out-dir "$out"
 
       ${maybeLeaveBuildAndTestSubdir}
 
