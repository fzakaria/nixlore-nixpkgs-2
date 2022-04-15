From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] deno: refactor platform checks
Date: Fri, 15 Apr 2022 02:15:16 +0000
Message-ID: <168740.patch.6db79fb69897@nixpkgs.nixlore.dev>
In-Reply-To: <168740@nixpkgs.nixlore.dev>
References: <168740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168740/commits/6db79fb6989769bcd026e5aa27def18da45e44f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/deno/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
index feb85a153e66..13f09bf41d16 100644
--- a/pkgs/development/web/deno/default.nix
+++ b/pkgs/development/web/deno/default.nix
@@ -33,8 +33,8 @@ rustPlatform.buildRustPackage rec {
   buildAndTestSubdir = "cli";
 
   buildInputs = lib.optionals stdenv.isDarwin
-    [ libiconv libobjc Security CoreServices Metal Foundation QuartzCore ]
-  ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [ lld ];
+    ([ libiconv libobjc Security CoreServices Metal Foundation QuartzCore ]
+      ++ lib.optionals stdenv.isAarch64 [ lld ]);
 
   # The v8 package will try to download a `librusty_v8.a` release at build time to our read-only filesystem
   # To avoid this we pre-download the file and export it via RUSTY_V8_ARCHIVE
