From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] mix-release: add comments
Date: Sun, 06 Jun 2021 00:57:19 +0000
Message-ID: <125885.patch.27d4c6811e92@nixpkgs.nixlore.dev>
In-Reply-To: <125885@nixpkgs.nixlore.dev>
References: <125885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125885/commits/27d4c6811e923dd771d68e74a061b66da126abe6
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/mix-release.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index ecb15628c32e..e096bdee0cfd 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -82,6 +82,9 @@ stdenv.mkDerivation (overridable // {
     runHook postInstall
   '';
 
+  # Stripping of the binary is intentional
+  # even though it does not affect beam files
+  # it is necessary for NIFs binaries
   postFixup = ''
     if [ -e "$out/bin/${pname}.bat" ]; then # absent in special cases, i.e. elixir-ls
       rm "$out/bin/${pname}.bat" # windows file
@@ -97,6 +100,8 @@ stdenv.mkDerivation (overridable // {
     # closure size
     if [ -e $out/erts-* ]; then
       echo "ERTS found in $out - removing references to erlang to reduce closure size"
+      # there is a link in $out/erts-*/bin/start always
+      # sometimes there are links in dependencies like bcrypt compiled binaries
       for file in $(rg "${erlang}/lib/erlang" "$out" --text --files-with-matches); do
         substituteInPlace "$file" --replace "${erlang}/lib/erlang" "$out"
       done
