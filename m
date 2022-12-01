From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-daemon: allow registry paths to be... paths
Date: Thu, 01 Dec 2022 00:09:22 +0000
Message-ID: <203834.patch.d9449adefa6b@nixpkgs.nixlore.dev>
In-Reply-To: <203834@nixpkgs.nixlore.dev>
References: <203834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203834/commits/d9449adefa6bf687441f6d5e5ba904dd331df44c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently paths are handled by `types.package`, whose semantics are a
bit of a mess. In particular, it converts path values to derivations
using `toDerivation`, which will lead to problems when flake `outPath`s
become paths in https://github.com/NixOS/nix/pull/6530.

This change makes the "incompatible changes" section in the above PR
obsolete: `nix.registry.nixpkgs.flake = nixpkgs;` works as expected (the
flake is copied to the store).

(cherry picked from commit bcb5f0decca13c2bd666ee0a2b306b162117bd71)
---
 nixos/modules/services/misc/nix-daemon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 26e7cbfca733..8eb1ed53d0c7 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -414,6 +414,7 @@ in
               str
               int
               bool
+              path
               package
             ]);
           in
