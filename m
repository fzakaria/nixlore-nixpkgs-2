From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud: Add phpExtraExtensions
Date: Tue, 12 Jan 2021 11:34:38 +0000
Message-ID: <109035.rc555705306@nixpkgs.nixlore.dev>
In-Reply-To: <109035.patch.0ff63a3fa6f5@nixpkgs.nixlore.dev>
References: <109035@nixpkgs.nixlore.dev> <109035.patch.0ff63a3fa6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109035#discussion_r555705306
X-GitHub-Login: Ma27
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

I'm wondering if that should be factored out into `lib/types.nix` (cc @Infinisil )
