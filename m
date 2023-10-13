From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Fri, 13 Oct 2023 23:06:13 +0000
Message-ID: <260006.rc1358950062@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1358091490@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1358091490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1358950062
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,885 +1,659 @@
> [...]
> +    environment.etc."prosody/prosody.cfg.lua".text =
> +      let
> +        toFormat = attrs: concatStringsSep "\n" (mapAttrsToList (k: v: ''${k} = ${toStr v}'') (filterAttrs (_: v: v != null) attrs));
> +
> +        toStr = v:
> +          if builtins.isString v then
> +            # prosody will directly pass environment variables into its configuration file which have `ENV_` as a prefix
> +            if hasPrefix "ENV_" v then v else ''"${toString v}"''

ok i pushed a separate commit so you could review more easily... please feel free to suggest any wording changes which will make this more prominent 🙇‍♂️
