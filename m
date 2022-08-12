From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.05] nixos/tautulli: add option to open firewall
Date: Fri, 12 Aug 2022 15:23:30 +0000
Message-ID: <186222.c1213229869@nixpkgs.nixlore.dev>
In-Reply-To: <186222@nixpkgs.nixlore.dev>
References: <186222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186222#issuecomment-1213229869
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This blocks the 22.05 channel:
```
error: attribute 'mdDoc' missing

       at /nix/store/nhram71s150gc95fljjq8dgcfjjkpkr9-nixos/modules/services/misc/tautulli.nix:38:23:

           37|         default = false;
           38|         description = lib.mdDoc "Open ports in the firewall for Tautulli.";
             |                       ^
           39|       };

       … while evaluating the attribute 'description'

       at /nix/store/nhram71s150gc95fljjq8dgcfjjkpkr9-nixos/modules/services/misc/tautulli.nix:38:9:

           37|         default = false;
           38|         description = lib.mdDoc "Open ports in the firewall for Tautulli.";
             |         ^
           39|       };
Cacheable portion of option doc build failed.
Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.

Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
```
