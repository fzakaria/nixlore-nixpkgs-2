From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Wed, 12 Jul 2023 11:48:34 +0000
Message-ID: <241528.rc1261061053@nixpkgs.nixlore.dev>
In-Reply-To: <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1261061053
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,148 @@
> [...]
> +          (cfg.package.overrideAttrs (old: {
> +            installPhase =
> +              (old.installPhase or "")
> +              + ''
> +                rm -rf $out/share/fish
> +              '';
> +          }))
> +        ];

```suggestion
      systemPackages =
        if cfg.loadInNixShell then 
          [cfg.package]
        else [
          #direnv has a fish library which sources direnv for some reason
          (cfg.package.overrideAttrs (old: {
            installPhase =
              (old.installPhase or "")
              + ''
                rm -rf $out/share/fish
              '';
          }))
        ];
```
