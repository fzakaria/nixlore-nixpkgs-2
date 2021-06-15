From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level/release.nix: include ocamlPackages in nixpkgs:trunk again
Date: Tue, 15 Jun 2021 11:25:05 +0000
Message-ID: <126934.patch.41ca77271756@nixpkgs.nixlore.dev>
In-Reply-To: <126934@nixpkgs.nixlore.dev>
References: <126934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126934/commits/41ca772717560d4cb9d5a0f1c2188ded26f37042
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages has been removed in the past due to build capacity
shortage, this situation is not today's anymore, so we can remove this
“temporary” workaround.

The stress caused by this shouldn't be too bad — the whole ocamlPackages
set builds under one hour on normal hardware.

I'll leave it to the respective ecosystem's maintainers or other
concerned parties to re-add the remaining package sets like perlPackages
or rPackages.
---
 pkgs/top-level/release.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index e04b6e7e681a..1cdc62adb701 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -203,7 +203,6 @@ let
 
       #emacsPackages = packagePlatforms pkgs.emacsPackages;
       #rPackages = packagePlatforms pkgs.rPackages;
-      ocamlPackages = { };
       perlPackages = { };
 
       darwin = packagePlatforms pkgs.darwin // {
