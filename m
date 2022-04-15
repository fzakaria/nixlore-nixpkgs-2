From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] deno: fix build on aarch64 darwin
Date: Fri, 15 Apr 2022 02:15:15 +0000
Message-ID: <168740.patch.f04a2a490b4b@nixpkgs.nixlore.dev>
In-Reply-To: <168740@nixpkgs.nixlore.dev>
References: <168740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168740/commits/f04a2a490b4baa236deb50cbaec533ac3e72dada
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/deno/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
index 1e49c9e1ecb1..feb85a153e66 100644
--- a/pkgs/development/web/deno/default.nix
+++ b/pkgs/development/web/deno/default.nix
@@ -2,9 +2,9 @@
 , lib
 , callPackage
 , fetchFromGitHub
-, rust
 , rustPlatform
 , installShellFiles
+, lld
 , libiconv
 , libobjc
 , Security
@@ -33,7 +33,8 @@ rustPlatform.buildRustPackage rec {
   buildAndTestSubdir = "cli";
 
   buildInputs = lib.optionals stdenv.isDarwin
-    [ libiconv libobjc Security CoreServices Metal Foundation QuartzCore ];
+    [ libiconv libobjc Security CoreServices Metal Foundation QuartzCore ]
+  ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [ lld ];
 
   # The v8 package will try to download a `librusty_v8.a` release at build time to our read-only filesystem
   # To avoid this we pre-download the file and export it via RUSTY_V8_ARCHIVE
