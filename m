From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake.nix: NixOS `nixpkgs` registry pin as `nixos`
Date: Sun, 23 Oct 2022 19:52:51 +0000
Message-ID: <197424.patch.a2515f187d87@nixpkgs.nixlore.dev>
In-Reply-To: <197424@nixpkgs.nixlore.dev>
References: <197424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197424/commits/a2515f187d878de7096e6761758e68d58c3208e1
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a given NixOS system, if a user discovers the `nix.registry` option,
they may wish to set the nixpkgs of their system as a pin for
convenience, and rightfully so.

However, pinning the global nixpkgs to a `/nix/store` path can wreak
havoc with the lockfile of any other flake with an indirect reference
to nixpkgs, borking it for anyone who tries to call it remotely.

This is simply bad UX. It should be hard to do the wrong thing, but
this is nearly inevitable.

Instead of expecting the user to discover this on their own, we should
offer them the convenience of a pinning of their system's nixpkgs as
`nixos` and encourage them to use it as their "goto" nixpkgs, analogous
to `<nixpkgs>` in "pre-flake" material, but more precise.

Since we can expect this reference to exist we can always point to it
in documentation and reference material.
---
 flake.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/flake.nix b/flake.nix
index 67ecfc6eb084..ceeb4f2ea311 100644
--- a/flake.nix
+++ b/flake.nix
@@ -26,6 +26,7 @@
                 system.nixos.versionSuffix =
                   ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
                 system.nixos.revision = final.mkIf (self ? rev) self.rev;
+                nix.registry.nixos.flake = "${self}";
               }];
             } // lib.optionalAttrs (! args?system) {
               # Allow system to be set modularly in nixpkgs.system.
