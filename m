From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyperfine: add runtime dependency on bash.out
Date: Mon, 24 Oct 2022 11:39:15 +0000
Message-ID: <197531.patch.64a48ea157c9@nixpkgs.nixlore.dev>
In-Reply-To: <197531@nixpkgs.nixlore.dev>
References: <197531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197531/commits/64a48ea157c9e55936c907f1ca39bde4673fab4f
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hyperfine calls `sh -c` at runtime and the `bash.out` derivation sets `sh` as
alias for `bash`. Usually `sh` should be in the PATH from the OS already,
however when using `nix bundle` you can run into situations
where this is no longer given as there is no explicit dependency specified.
---
 pkgs/tools/misc/hyperfine/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/hyperfine/default.nix b/pkgs/tools/misc/hyperfine/default.nix
index cd5fb46d84a2..717e3b926f80 100644
--- a/pkgs/tools/misc/hyperfine/default.nix
+++ b/pkgs/tools/misc/hyperfine/default.nix
@@ -4,6 +4,7 @@
 , installShellFiles
 , stdenv
 , Security
+, bash
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,6 +20,8 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ installShellFiles ];
   buildInputs = lib.optional stdenv.isDarwin Security;
+  propagatedBuildInputs = [ bash.out # hyperfine uses 'sh -c' which gets symlinked as alias for bash by this derivation
+                          ];
 
   postInstall = ''
     installManPage doc/hyperfine.1
