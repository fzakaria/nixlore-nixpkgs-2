From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keyd: add `extraConfig` option
Date: Fri, 06 Oct 2023 14:30:17 +0000
Message-ID: <258189.rc1348799861@nixpkgs.nixlore.dev>
In-Reply-To: <258189@nixpkgs.nixlore.dev>
References: <258189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258189#discussion_r1348799861
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -82,21 +96,23 @@ in
> [...]
> +              let
> +                settings = settingsFormat.generate "keyd-${name}.conf" options.settings;
> +              in
> +              ''
>                  [ids]
>                  ${concatStringsSep "\n" options.ids}
> +
> +                ${builtins.readFile settings}

This is an [IFD](https://nixos.wiki/wiki/Import_From_Derivation).

I am not sure if it is fine to use IFD in NixOS modules.  I find an [example](https://github.com/NixOS/nixpkgs/pull/189587) which removes its usage.
