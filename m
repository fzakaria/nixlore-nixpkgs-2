From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: fix registry flake type
Date: Sun, 01 Aug 2021 19:57:10 +0000
Message-ID: <131814.rc680558342@nixpkgs.nixlore.dev>
In-Reply-To: <131814.rc680328528@nixpkgs.nixlore.dev>
References: <131814@nixpkgs.nixlore.dev> <131814.rc680328528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131814#discussion_r680558342
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -458,7 +458,7 @@ in
>                  description = "The flake reference to which <option>from></option> is to be rewritten.";
>                };
>                flake = mkOption {
> -                type = types.unspecified;
> +                type = types.attrs;

Thanks, oversight fixed in [force-push](https://github.com/NixOS/nixpkgs/compare/73e30951325fe4cd3d5a1ac7def809ae43685138..ecae25c3ef137d972e909eb0e85960d90481789e). The literalExample is actually correct and refers to a hypothetical `nixpkgs` input, which is a flake, hence an attrs.
