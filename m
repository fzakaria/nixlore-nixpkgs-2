From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix bash completion for stable nix-* commands with Nix 2.4
Date: Fri, 26 Nov 2021 11:16:55 +0000
Message-ID: <147459.rc757421331@nixpkgs.nixlore.dev>
In-Reply-To: <147459.patch.8e92630aae97@nixpkgs.nixlore.dev>
References: <147459@nixpkgs.nixlore.dev> <147459.patch.8e92630aae97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147459#discussion_r757421331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -546,7 +546,7 @@ in
>        [ nix
>          pkgs.nix-info
>        ]
> -      ++ optional (config.programs.bash.enableCompletion && !versionAtLeast nixVersion "2.4pre") pkgs.nix-bash-completions;
> +      ++ optional (config.programs.bash.enableCompletion) pkgs.nix-bash-completions;

nit

```suggestion
      ++ optional config.programs.bash.enableCompletion pkgs.nix-bash-completions;
```
