From: "jD91mZM2" <me@krake.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake.nix: Make all nixosSystems overridable
Date: Fri, 23 Oct 2020 16:34:17 +0000
Message-ID: <101475.patch.64c7598598fd@nixpkgs.nixlore.dev>
In-Reply-To: <101475@nixpkgs.nixlore.dev>
References: <101475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101475/commits/64c7598598fdf5b25f03c8cec7b61675b9dd5f51
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/nix-community/nixos-generators/pull/76. I don't
mean to say you should do it just because of this one project, but this
is an example of how it might be used - I'm sure there are other reasons
to override a nixosSystem
---
 flake.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/flake.nix b/flake.nix
index cf0185d3ad6a..5eb24e90c886 100644
--- a/flake.nix
+++ b/flake.nix
@@ -25,7 +25,7 @@
     in
     {
       lib = lib.extend (final: prev: {
-        nixosSystem = { modules, ... } @ args:
+        nixosSystem = final.makeOverridable ({ modules, ... } @ args:
           import ./nixos/lib/eval-config.nix (args // {
             modules =
               let
@@ -54,7 +54,7 @@
                   };
                 }
               ];
-          });
+          }));
       });
 
       checks.x86_64-linux.tarball = jobs.tarball;
