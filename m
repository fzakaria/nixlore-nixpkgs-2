From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/container-config: Only use `true` as fallback
Date: Fri, 21 Jan 2022 12:55:44 +0000
Message-ID: <155962.rc789635273@nixpkgs.nixlore.dev>
In-Reply-To: <155962.patch.b1f70216575e@nixpkgs.nixlore.dev>
References: <155962@nixpkgs.nixlore.dev> <155962.patch.b1f70216575e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155962#discussion_r789635273
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/container-config.nix b/nixos/modules/virtualisation/container-config.nix
> @@ -18,7 +18,7 @@ with lib;
>      services.openssh.startWhenNeeded = mkDefault true;
>  
>      # Shut up warnings about not having a boot loader.
> -    system.build.installBootLoader = "${pkgs.coreutils}/bin/true";
> +    system.build.installBootLoader = lib.mkDefault "${pkgs.coreutils}/bin/true";

Previously `isContainer = true` _did_ cause `bin/true` to be set, so I think this should be `mkForce`.


```
$ nix repl https://github.com/NixOS/nixpkgs/archive/nixos-21.05.tar.gz
nix-repl> n = (nixos { boot.isContainer = true; })

nix-repl> n.config.system.build.installBootLoader
"/nix/store/y41s1vcn0irn9ahn9wh62yx2cygs7qjj-coreutils-8.32/bin/true"

```

Seems like I was too busy yesterday to figure out the right question.
