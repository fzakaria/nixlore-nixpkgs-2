From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make swraid optional
Date: Fri, 14 Jul 2023 22:49:58 +0000
Message-ID: <183314.rc1264226934@nixpkgs.nixlore.dev>
In-Reply-To: <183314.patch.7d2124f9e320@nixpkgs.nixlore.dev>
References: <183314@nixpkgs.nixlore.dev> <183314.patch.7d2124f9e320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183314#discussion_r1264226934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/swraid.nix b/nixos/modules/tasks/swraid.nix
> @@ -1,47 +1,71 @@
> [...]
>  
> -  cfg = config.boot.initrd.services.swraid;
> +  cfg = config.boot.swraid;
>  
>  in {
>  
> -  options.boot.initrd.services.swraid = {
> +  options.boot.swraid = {

We missed adding a mkRenamedOption for this

```
       error: attribute 'swraid' missing

       at /nix/store/6vrnicwhzppfy58v8l8jhpjplzckd74k-source/configuration.nix:103:78:

          102|       # https://github.com/numtide/srvos/blob/master/common/default.nix#L20
          103|       systemd.enable = lib.mkDefault (!config.boot.initrd.network.enable && !config.boot.initrd.services.swraid.enable && !config.boot.isContainer);
             |                                                                              ^
          104|     };
```
