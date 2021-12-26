From: "Michael Stone" <m@mstone.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.matklad.rust-analyzer: fix #152285 on aarch64-darwin
Date: Sun, 26 Dec 2021 22:39:08 +0000
Message-ID: <152286.patch.f09e53f28142@nixpkgs.nixlore.dev>
In-Reply-To: <152286@nixpkgs.nixlore.dev>
References: <152286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152286/commits/f09e53f28142ea584bf2c74a9b266eb7cc571eb7
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rust-analyzer vscode extension depends on vsce which depends on keytar
which needs the AppKit and Security frameworks on Darwin.
---
 pkgs/misc/vscode-extensions/rust-analyzer/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/rust-analyzer/default.nix b/pkgs/misc/vscode-extensions/rust-analyzer/default.nix
index 0580fc7d56ae..fa08acb84c60 100644
--- a/pkgs/misc/vscode-extensions/rust-analyzer/default.nix
+++ b/pkgs/misc/vscode-extensions/rust-analyzer/default.nix
@@ -8,6 +8,8 @@
 , esbuild
 , pkg-config
 , libsecret
+, stdenv
+, darwin
 , setDefaultServerPath ? true
 }:
 
@@ -40,6 +42,9 @@ let
       jq moreutils esbuild
       # Required by `keytar`, which is a dependency of `vsce`.
       pkg-config libsecret
+    ] ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.AppKit
+      darwin.apple_sdk.frameworks.Security
     ];
 
     # Follows https://github.com/rust-analyzer/rust-analyzer/blob/41949748a6123fd6061eb984a47f4fe780525e63/xtask/src/dist.rs#L39-L65
