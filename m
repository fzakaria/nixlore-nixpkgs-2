From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildGoModule: fix runVend assert
Date: Sun, 20 Feb 2022 20:59:15 +0000
Message-ID: <161107.patch.d31833cff8da@nixpkgs.nixlore.dev>
In-Reply-To: <161107@nixpkgs.nixlore.dev>
References: <161107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161107/commits/d31833cff8da94d2034505b9a8053ad1b89bc9cb
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently this silently fails instead of causing an eval error
---
 pkgs/development/go-modules/generic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 76d0dc961c5a..9f49e804cc31 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -42,7 +42,7 @@
 , meta ? {}
 
 # disabled
-, runVend ? false
+, runVend ? ""
 
 # Not needed with buildGoModule
 , goPackagePath ? ""
@@ -55,7 +55,7 @@
 
 with builtins;
 
-assert runVend != false -> throw "`runVend` has been replaced by `proxyVendor`";
+assert runVend != "" -> throw "`runVend` has been replaced by `proxyVendor`";
 
 assert goPackagePath != "" -> throw "`goPackagePath` is not needed with `buildGoModule`";
 
