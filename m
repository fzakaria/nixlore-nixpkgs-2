From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/locate Add support for plocate
Date: Sun, 23 Jan 2022 03:28:33 +0000
Message-ID: <156185.rc790210971@nixpkgs.nixlore.dev>
In-Reply-To: <156185.patch.7af99c286c15@nixpkgs.nixlore.dev>
References: <156185@nixpkgs.nixlore.dev> <156185.patch.7af99c286c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156185#discussion_r790210971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -244,10 +247,10 @@ in {
> [...]
> +              ${optionalString (cfg.localuser != null && ! isMorPLocate) "--localuser=${cfg.localuser}"} \
>                --output=${toString cfg.output} ${concatStringsSep " " cfg.extraFlags}
>            '';
> -        environment = optionalAttrs (!isMLocate) {
> +        environment = optionalAttrs (!isMorPLocate) {
>            PRUNEFS = concatStringsSep " " cfg.pruneFS;
>            PRUNEPATHS = concatStringsSep " " cfg.prunePaths;
>            PRUNENAMES = concatStringsSep " " cfg.pruneNames;

Can you also carry over https://github.com/SuperSandro2000/nixpkgs/commit/0f7c24a12133e191903c14cdd4ce9a982e692c67#diff-7b0b4fcaa808c3b1572ab48be3a2f5fb12a79f0e1930c124fe2b7b0136df8996R291 ? If you want, you can also add yourself.
