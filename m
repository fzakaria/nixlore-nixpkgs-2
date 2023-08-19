From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fzf-make: add preview dependencies
Date: Sat, 19 Aug 2023 13:17:05 +0000
Message-ID: <250187.patch.aa1b22fac38e@nixpkgs.nixlore.dev>
In-Reply-To: <250187@nixpkgs.nixlore.dev>
References: <250187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250187/commits/aa1b22fac38e45d21a418985c65882583f0830a8
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/fzf-make/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/fzf-make/default.nix b/pkgs/development/tools/misc/fzf-make/default.nix
index 23017c0afaa3..91cdc3610d71 100644
--- a/pkgs/development/tools/misc/fzf-make/default.nix
+++ b/pkgs/development/tools/misc/fzf-make/default.nix
@@ -2,6 +2,9 @@
 , rustPlatform
 , fetchFromGitHub
 , makeBinaryWrapper
+, runtimeShell
+, bat
+, gnugrep
 , gnumake
 }:
 
@@ -24,7 +27,8 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     wrapProgram $out/bin/fzf-make \
-      --suffix PATH : ${lib.makeBinPath [ gnumake ]}
+      --set SHELL ${runtimeShell} \
+      --suffix PATH : ${lib.makeBinPath [ bat gnugrep gnumake ]}
   '';
 
   meta = with lib; {
