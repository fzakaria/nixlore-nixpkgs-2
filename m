From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-notes 22.11: improve i18n notes
Date: Sat, 28 Jan 2023 17:41:38 +0000
Message-ID: <209514.rc1089780986@nixpkgs.nixlore.dev>
In-Reply-To: <209514.patch.815f80230947@nixpkgs.nixlore.dev>
References: <209514@nixpkgs.nixlore.dev> <209514.patch.815f80230947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209514#discussion_r1089780986
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -98,9 +98,10 @@ In addition to numerous new and upgraded packages, this release includes the fol
> [...]
>    changed and support for single hyphen arguments was dropped.
>  
> -- `i18n.supportedLocales` is now only generated with the locales set in `i18n.defaultLocale` and `i18n.extraLocaleSettings`.
> -  - This reduces the final system closure size by up to 200MB.
> -  - If you require all locales installed, set the option to ``[ "all" ]``.
> +- locales generated through `i18n.supportedLocales` now only contain the locales set in `i18n.defaultLocale` and `i18n.extraLocaleSettings`.
> +  - Previously by default all locales where generated which used about 200MB.
> +  - If you set a different locale in your desktop environment or `LC_*` variables then defined in the above listed options, you need to adjust your config to avoid breakages.

typo: then → than

Maybe give a concrete suggestion like
``If you set a different locale in your desktop environment or `LC_*` variables than defined in the above listed options, you need to add the locale to `i18n.extraLocaleSettings`.``
?
