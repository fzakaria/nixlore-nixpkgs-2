From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] neovide: ba42855 -> 0b976c3
Date: Fri, 14 May 2021 14:52:31 +0000
Message-ID: <122998.patch.a0bc1ab4804d@nixpkgs.nixlore.dev>
In-Reply-To: <122998@nixpkgs.nixlore.dev>
References: <122998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122998/commits/a0bc1ab4804db752414ea3e6211bbbec3f68e909
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simplify packaging, since upstream applied proposed pull request.
---
 .../editors/neovim/neovide/default.nix           | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/editors/neovim/neovide/default.nix b/pkgs/applications/editors/neovim/neovide/default.nix
index 9373a510faa6..99c019e281dd 100644
--- a/pkgs/applications/editors/neovim/neovide/default.nix
+++ b/pkgs/applications/editors/neovim/neovide/default.nix
@@ -18,39 +18,31 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "neovide";
-  version = "20210503";
+  version = "20210515";
 
   src =
     let
       repo = fetchFromGitHub {
         owner = "Kethku";
         repo = "neovide";
-        rev = "ba42855f4c0f8b8b35c8cfd2c0572241f2a0112e";
-        sha256 = "sha256-DQrkdm8K09gCIYJHpQB6wBs4Jqee0aMklSw3eba+4qQ=";
+        rev = "0b976c3d28bbd24e6c83a2efc077aa96dde1e9eb";
+        sha256 = "sha256-asaOxcAenKdy/yJvch3HFfgnrBnQagL02UpWYnz7sa8=";
       };
     in
     runCommand "source" { } ''
       cp -R ${repo} $out
       chmod -R +w $out
       # Reasons for patching Cargo.toml:
-      # - For package sdl2-sys disable feature bundled, which is pulled in by
-      #   target windows and can not be disabled with cargo resolver version 1.
-      #   By updating resolver to version 2, the features are disabled. See
-      #   also:
-      #     https://doc.rust-lang.org/cargo/reference/resolver.html#feature-resolver-version-2
-      #   This change is proposed upstream in following PR:
-      #     https://github.com/Kethku/neovide/pull/652
       # - I got neovide built with latest compatible skia-save version 0.35.1
       #   and I did not try to get it with 0.32.1 working. Changing the skia
       #   version is time consuming, because of manual dependecy tracking and
       #   long compilation runs.
       sed -i $out/Cargo.toml \
-        -e '/\[package\]/a resolver = "2"' \
         -e '/skia-safe/s;0.32.1;0.35.1;'
       cp ${./Cargo.lock} $out/Cargo.lock
     '';
 
-  cargoSha256 = "sha256-DsRXpsCH4Y2vk54QT5n/5YQAcXLKIqRfvOcrOdZmccU=";
+  cargoSha256 = "sha256-XMPRM3BAfCleS0LXQv03A3lQhlUhAP8/9PdVbAUnfG0=";
 
   SKIA_OFFLINE_SOURCE_DIR =
     let
