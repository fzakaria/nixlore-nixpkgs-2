From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Tue, 15 Nov 2022 09:30:47 +0000
Message-ID: <199363.rc1022548690@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1021685602@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1021685602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1022548690
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -294,16 +294,36 @@ in
> [...]
> +          options = {
> +            prefix = mkOption {
> +              type = types.path;
> +              description = lib.mdDoc "The prefix under which modules from this source are found.";
> +            };
> +            name = mkOption {
> +              type = with types; nullOr (strMatching "[a-zA-Z0-9._+-]+");
> +              default = null;

Agreed, will do this.

> we may want to add `config.nixos.extraModuleSources = [ { name = "nixos-config"; prefix = ./.; } ];` to the `/etc/nixos/configuration.nix` template.

I'm not convinced. Seems like a lot of boilerplate for something the vast majority of people won't care about (and if that file is indeed destined to be in `/etc/nixos/configuration.nix`, then `<nixos-config/X>` isn't a lot better than `/etc/nixos/X`).
