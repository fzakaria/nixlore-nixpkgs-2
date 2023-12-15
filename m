From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: add variant to not set ForwardX11
Date: Fri, 15 Dec 2023 00:38:25 +0000
Message-ID: <253147.rc1427437008@nixpkgs.nixlore.dev>
In-Reply-To: <253147.patch.88946fe4d808@nixpkgs.nixlore.dev>
References: <253147@nixpkgs.nixlore.dev> <253147.patch.88946fe4d808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253147#discussion_r1427437008
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -305,11 +303,8 @@ in
> [...]
>  
> -        ${optionalString cfg.setXAuthLocation ''
> -          XAuthLocation ${pkgs.xorg.xauth}/bin/xauth
> -        ''}
> -
> -        ForwardX11 ${if cfg.forwardX11 then "yes" else "no"}
> +        ${optionalString cfg.setXAuthLocation "XAuthLocation ${pkgs.xorg.xauth}/bin/xauth"}
> +        ${lib.optionalString (cfg.forwardX11 != null) "ForwardX11 ${if cfg.forwardX11 then "yes" else "no"}"}

I'd prefer not touching XAuthLocation unnecessarily, as reformatting is the bane of `git blame`.

```suggestion
        ${optionalString cfg.setXAuthLocation ''
          XAuthLocation ${pkgs.xorg.xauth}/bin/xauth
        ''}
        ${lib.optionalString (cfg.forwardX11 != null) ''
          ForwardX11 ${if cfg.forwardX11 then "yes" else "no"}
        ''}
```

When templating a config file i believe multiline formatting is better anyway
