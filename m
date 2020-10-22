From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-meta.nix: Fix message for `nix build` users as well
Date: Thu, 22 Oct 2020 12:51:21 +0000
Message-ID: <101367.patch.e8b62f43f802@nixpkgs.nixlore.dev>
In-Reply-To: <101367@nixpkgs.nixlore.dev>
References: <101367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101367/commits/e8b62f43f8024b6feb5f17e9ccadd0709910245c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in:
https://discourse.nixos.org/t/why-isnt-config-nixpkgs-config-nix-evaluated-for-nix-build/9579

It's a bit nontrivial that `nix build` needs the `--impure` flag in
order to evaluate ~/.config/nixpkgs/config.nix.
---
 pkgs/stdenv/generic/check-meta.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 160ca5d4e068..ab6199401625 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -130,9 +130,14 @@ let
         { nixpkgs.config.allow${allow_attr} = true; }
       in configuration.nix to override this.
       ${rebuild_amendment attrs}
-      c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
+      c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command* you can add
         { allow${allow_attr} = true; }
       to ~/.config/nixpkgs/config.nix.
+
+      *: If you use nixUnstable's flakes syntax (e.g `nix profile install nixpkgs#<package>`),
+         and, you have set in your config `allow${allow_attr}`, it will fail unless you use
+         `--impure`. Note that this is not recommended as a proper solution, as it breaks
+         caching.
     '';
 
   remediate_insecure = attrs:
