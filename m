From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stop premature warnings, including `nix.settings` migration
Date: Mon, 21 Mar 2022 13:45:53 +0000
Message-ID: <163451.rc831124021@nixpkgs.nixlore.dev>
In-Reply-To: <163451.rc831076777@nixpkgs.nixlore.dev>
References: <163451@nixpkgs.nixlore.dev> <163451.rc831076777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163451#discussion_r831124021
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -904,6 +904,34 @@ rec {
> [...]
> +    /*
> +      Options intended for reading by user modules/configuration should set this
> +      to false.
> +
> +      Usually the user modules don't read the option and we want to hold nixpkgs
> +      itself to a high standard immediately.
> +      */
> +    warnWhenRead ? true

> 1. It doesn't catch writes

It always catches writes, as soon as the old option is unsupported. That's what the `doRename` `warn` parameter does.

> 2. it will have false positives

This is a good point. I figured read usage is such a rare case that we could keep the old behavior, but we shouldn't, because we'll get it wrong at some point.

> just don't warn

Done.
