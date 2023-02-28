From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rathole: disable tests, as they loop forever
Date: Tue, 28 Feb 2023 11:00:39 +0000
Message-ID: <218788.patch.c2ec147ddb8f@nixpkgs.nixlore.dev>
In-Reply-To: <218788@nixpkgs.nixlore.dev>
References: <218788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218788/commits/c2ec147ddb8fae0a0e847902d0d869e88db45d45
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/210755422
(cherry picked from commit 42748f7eea63167a41b4b60a2a162500379f6847)
---
 pkgs/tools/networking/rathole/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/rathole/default.nix b/pkgs/tools/networking/rathole/default.nix
index 206849bd41f7..c228016276a1 100644
--- a/pkgs/tools/networking/rathole/default.nix
+++ b/pkgs/tools/networking/rathole/default.nix
@@ -25,6 +25,8 @@ rustPlatform.buildRustPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
+  doCheck = false; # https://github.com/rapiz1/rathole/issues/222
+
   meta = with lib; {
     description = "A lightweight and high-performance reverse proxy for NAT traversal, written in Rust";
     homepage = "https://github.com/rapiz1/rathole";
