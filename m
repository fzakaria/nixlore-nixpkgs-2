From: "ThoFrank" <thomas@franks-im-web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fixed vscode rust-analyzer on darwin
Date: Wed, 22 Dec 2021 09:19:03 +0000
Message-ID: <151719.patch.0fe65db6ce55@nixpkgs.nixlore.dev>
In-Reply-To: <151719@nixpkgs.nixlore.dev>
References: <151719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151719/commits/0fe65db6ce5523b46ddda58aa4037a758df922f3
X-GitHub-Login: ThoFrank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix               | 1 +
 pkgs/misc/vscode-extensions/rust-analyzer/default.nix | 7 +++++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 92abfb54c2af..1423c4a729e8 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -14,6 +14,7 @@
 , moreutils
 , racket-minimal
 , clojure-lsp
+, darwin
 }:
 
 let
diff --git a/pkgs/misc/vscode-extensions/rust-analyzer/default.nix b/pkgs/misc/vscode-extensions/rust-analyzer/default.nix
index 0580fc7d56ae..ea0f4cb6a415 100644
--- a/pkgs/misc/vscode-extensions/rust-analyzer/default.nix
+++ b/pkgs/misc/vscode-extensions/rust-analyzer/default.nix
@@ -9,6 +9,8 @@
 , pkg-config
 , libsecret
 , setDefaultServerPath ? true
+, stdenv
+, darwin
 }:
 
 let
@@ -42,6 +44,11 @@ let
       pkg-config libsecret
     ];
 
+    buildInputs = lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.Security
+      darwin.apple_sdk.frameworks.AppKit
+    ];
+
     # Follows https://github.com/rust-analyzer/rust-analyzer/blob/41949748a6123fd6061eb984a47f4fe780525e63/xtask/src/dist.rs#L39-L65
     postInstall = ''
       jq '
