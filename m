From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Wed, 12 Jul 2023 00:00:37 +0000
Message-ID: <141583.rc1260407728@nixpkgs.nixlore.dev>
In-Reply-To: <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r1260407728
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/preload.nix b/nixos/modules/programs/preload.nix
> @@ -0,0 +1,173 @@
> [...]
> +  options = {
> +    programs.preload = {
> +      enable = mkEnableOption "Preload loads files and executables to memory to speed up processes";
> +      settings = mkOption {
> +        type = types.submodule {
> +          freeformType = settingsFormat.type;
> +        };
> +        apply = recursiveUpdate default;

`default` can't be referenced here. Just moving it to the let block works.

Also `settings.default` should be `{}` to allow just using the default config.
