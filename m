From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake.nix: provide nixpkgs used to build nixos to modules
Date: Mon, 03 Apr 2023 12:27:32 +0000
Message-ID: <224471.patch.1434a626f2a7@nixpkgs.nixlore.dev>
In-Reply-To: <224471@nixpkgs.nixlore.dev>
References: <224471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224471/commits/1434a626f2a7c844c0eb198177b7a48f0446d9ae
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows NixOS modules to take `inputs` as an extra argument. This
may be useful for feeding version information into other config.

For example, I use this to inform a module which exposes a prometheus
metric on the date of the nixpkgs version used to build the
system (slightly abridged):

```
{ pkgs, config, inputs, ... }: {
  services.nginx.enable = true;
  services.nginx.virtualHosts."prometheus".root = pkgs.writeTextDir "/metrics" ''
    # HELP nixpkgs_date The timestamp of the last modification on the nixpkgs flake input used to build the system.
    # TYPE nixpkgs_date gauge
    nixpkgs_date ${toString inputs.nixpkgs.sourceInfo.lastModified}
  '';
}
```

This is mostly a convenience feature. Downstream flakes were already
able to set specialArgs.inputs themselves, but this makes
obtaining correct nixpkgs version information even in a flake which
uses multiple different nixpkgs versions a little more elegant.
---
 flake.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/flake.nix b/flake.nix
index f9442d8ea2d2..8debf8346a05 100644
--- a/flake.nix
+++ b/flake.nix
@@ -26,6 +26,18 @@
                   ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
                 system.nixos.revision = final.mkIf (self ? rev) self.rev;
               }];
+
+              # Provide an `inputs` argument to all modules, containing the nixpkgs flake itself.
+              #
+              # Merge specialArgs with those provided by the caller,
+              # in order to allow the caller to provide its own
+              # specialArgs, including replacing inputs if desired.
+              specialArgs = {
+                inputs = {
+                  nixpkgs = self;
+                } // args.specialArgs.inputs or {};
+              } // args.specialArgs or {};
+
             } // lib.optionalAttrs (! args?system) {
               # Allow system to be set modularly in nixpkgs.system.
               # We set it to null, to remove the "legacy" entrypoint's
