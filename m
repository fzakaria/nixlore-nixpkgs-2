From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nftables: extend check redirects
Date: Tue, 20 Jun 2023 23:14:58 +0000
Message-ID: <238846.patch.4895aa65fb26@nixpkgs.nixlore.dev>
In-Reply-To: <238846@nixpkgs.nixlore.dev>
References: <238846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238846/commits/4895aa65fb267b548d69316bc1e0236e86b3d6d3
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `checkPhase` script that runs `nft --check` uses libredirect to link
/etc/services and /etc/protocols inside the sandbox.
The problem is that it resets NIX_REDIRECTS *after* running the
user-provided `preCheckRuleset`, so it's not possible to add more
redirects.

This adds the generated /etc/hosts as well, needed to resolve static
hostnames, and a `:$NIX_REDIRECTS` to make this extensible.
---
 nixos/modules/services/networking/nftables.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index faff1dca89ba..ec76f8bb65d4 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -51,6 +51,12 @@ in
         This script gets run before the ruleset is checked. It can be used to
         create additional files needed for the ruleset check to work, or modify
         the ruleset for cases the build environment cannot cover.
+
+        You can also create a redirect from a path outside the build sandbox to
+        any given file (provided it is available at build time) like this:
+        ```bash
+          export NIX_REDIRECTS="/path/to/redirect=''${someFile}"
+        ```
       '';
     };
 
@@ -144,7 +150,11 @@ in
           checkPhase = lib.optionalString cfg.checkRuleset ''
             cp $out ruleset.conf
             ${cfg.preCheckRuleset}
-            export NIX_REDIRECTS=/etc/protocols=${pkgs.buildPackages.iana-etc}/etc/protocols:/etc/services=${pkgs.buildPackages.iana-etc}/etc/services
+            export NIX_REDIRECTS=${concatStringsSep ":"
+              [ "/etc/protocols=${config.environment.etc.protocols.source}"
+                "/etc/services=${config.environment.etc.services.source}"
+                "/etc/hosts=${config.environment.etc.hosts.source}"
+              ]}''${NIX_REDIRECTS:+:$NIX_REDIRECTS}
             LD_PRELOAD="${pkgs.buildPackages.libredirect}/lib/libredirect.so ${pkgs.buildPackages.lklWithFirewall.lib}/lib/liblkl-hijack.so" \
               ${pkgs.buildPackages.nftables}/bin/nft --check --file ruleset.conf
           '';
