From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tayga: init
Date: Thu, 20 Oct 2022 20:06:44 +0000
Message-ID: <195735.rc1001064041@nixpkgs.nixlore.dev>
In-Reply-To: <195735.patch.16b789287654@nixpkgs.nixlore.dev>
References: <195735@nixpkgs.nixlore.dev> <195735.patch.16b789287654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195735#discussion_r1001064041
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tayga.nix b/nixos/modules/services/networking/tayga.nix
> @@ -0,0 +1,221 @@
> [...]
> +        default = false;
> +        description = lib.mdDoc "Use systemd-networkd to configure the nat64 tun device";
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    #networking.interfaces."${cfg.tunDevice}" = mkIf (!config.systemd.network.enable) {

I would like to check if systemd-networkd is enabled as on other lines. But `mkIf (!config.systemd.network.enable)` runs into infinitie recursion.
```
georg@rick:~/git/nixpkgs/ > nom-build -j0 . -A nixosTests.tayga
error: infinite recursion encountered

       at /home/georg/git/nixpkgs/lib/modules.nix:528:12:

          527|         zipAttrsWith (n: concatLists)
          528|           (map (module: let subtree = module.${attr}; in
             |            ^
          529|               if !(builtins.isAttrs subtree) then
(use '--show-trace' to show detailed location information)
Finished at 21:50:06 after 1s
```
