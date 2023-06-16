From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensmalltalk-vm: fix error message in the throw
Date: Fri, 16 Jun 2023 12:23:39 +0000
Message-ID: <238082.patch.757dbb6cb948@nixpkgs.nixlore.dev>
In-Reply-To: <238082@nixpkgs.nixlore.dev>
References: <238082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238082/commits/757dbb6cb948830c0a4f05cd0a878d8ff52be40b
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke evaluation on x86_64-darwin and probably other platforms.
---
 pkgs/development/compilers/opensmalltalk-vm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
index 1f392075b94a..6412cdb04d93 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/default.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/default.nix
@@ -181,4 +181,4 @@ let
   platform = stdenv.targetPlatform.system;
 in
   vmsByPlatform.${platform} or
-    (throw "Unsupported platform ${platform}: only the following platforms are supported: ${builtins.attrNames vmsByPlatform}")
+    (throw "Unsupported platform ${platform}: only the following platforms are supported: ${lib.concatStringsSep ", " (builtins.attrNames vmsByPlatform)}")
