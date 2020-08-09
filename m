From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networking: Set networking.search to [domain] by default
Date: Sun, 09 Aug 2020 04:39:22 +0000
Message-ID: <94986.patch.ce752e1f4368@nixpkgs.nixlore.dev>
In-Reply-To: <94986@nixpkgs.nixlore.dev>
References: <94986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94986/commits/ce752e1f436851d7eddb712d31caef8b733a64e0
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it is impossible to set `networking.search` to an empty list:
in this case the option will not appear in the config at all, which is
semantically different from having `search` with an empty list in
resolv.conf. There is a workaround – set `networking.search = ["."]`,
but it is not very obvious.

Change the logic of resolv.conf generation to always include the
`search` option and instead default it to `networking.domain` in the
NixOS module.

* For people who had `networking.search` unset, this will set it to the
  list consisting of their domain, which will result in `search
  <networking.domain>` being added to their `resolv.conf`, which is
  equivalent to having `search` option, i.e. the behaviour will not
  change.
* For people who set `networking.search` to a non-empty list exactly
  the same resolv.conf as before will be generated.
* For people who set `networking.search = []` previously this would
  have no effect, now it will actually result in the empty search list
  in their resolv.conf, which is, arguably, what they expect.
---
 nixos/modules/tasks/network-interfaces-scripted.nix | 2 +-
 nixos/modules/tasks/network-interfaces.nix          | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 9ba6ccfbe716..79f41814dc5d 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -118,7 +118,7 @@ let
                   ${optionalString (cfg.nameservers != [] && cfg.domain != null) ''
                     domain ${cfg.domain}
                   ''}
-                  ${optionalString (cfg.search != []) ("search " + concatStringsSep " " cfg.search)}
+                  search ${concatStringsSep " " cfg.search}
                   ${flip concatMapStrings cfg.nameservers (ns: ''
                     nameserver ${ns}
                   '')}
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 565868724ad5..0887082eab2d 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -468,7 +468,7 @@ in
     };
 
     networking.search = mkOption {
-      default = [];
+      default = lib.optional (cfg.domain != null) cfg.domain;
       example = [ "example.com" "local.domain" ];
       type = types.listOf types.str;
       description = ''
