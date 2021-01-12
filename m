From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud: Add phpExtraExtensions
Date: Tue, 12 Jan 2021 21:18:45 +0000
Message-ID: <109035.rc556101844@nixpkgs.nixlore.dev>
In-Reply-To: <109035.rc555705306@nixpkgs.nixlore.dev>
References: <109035@nixpkgs.nixlore.dev> <109035.rc555705306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109035#discussion_r556101844
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -116,6 +117,27 @@ in {
> [...]
> +    phpExtraExtensions = mkOption {
> +      type = with types; mkOptionType {
> +        name = "selectorFunction";
> +        description = "Function that selects PHP extensions from the list of available ones";
> +        check = isFunction;
> +        merge = _location: selectors: all: concatLists (map (selector: selector.value all) selectors);
> +        emptyValue = _all: [];
> +      };

Yeah sounds good. Then I think we can roll with this custom type here for now and once above PR is merged (or one like it, more likely) replace it
