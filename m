From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "buildGoPackage: remove references in $out/libexec"
Date: Fri, 28 Aug 2020 11:04:54 +0000
Message-ID: <96534.patch.7d8cd45025a4@nixpkgs.nixlore.dev>
In-Reply-To: <96534@nixpkgs.nixlore.dev>
References: <96534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96534/commits/7d8cd45025a41cce603a84b7452e63f7e98d8812
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b9ac86e7520adee0f9d18a700f8838fca9fe637a.
---
 pkgs/development/go-packages/generic/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
index 9d3c7c3d5733..54d1c743bee0 100644
--- a/pkgs/development/go-packages/generic/default.nix
+++ b/pkgs/development/go-packages/generic/default.nix
@@ -212,7 +212,6 @@ let
 
     preFixup = preFixup + ''
       find $out/bin -type f -exec ${removeExpr removeReferences} '{}' + || true
-      find $out/libexec -type f -exec ${removeExpr removeReferences} '{}' + || true
     '';
 
     strictDeps = true;
