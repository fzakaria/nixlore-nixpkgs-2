From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Improve `generators.toPretty`
Date: Thu, 17 Sep 2020 13:08:53 +0000
Message-ID: <97133.rc490229626@nixpkgs.nixlore.dev>
In-Reply-To: <97133.rc487939618@nixpkgs.nixlore.dev>
References: <97133@nixpkgs.nixlore.dev> <97133.rc487939618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97133#discussion_r490229626
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -205,12 +205,14 @@ rec {
>         (This means fn is type Val -> String.) */
>      allowPrettyValues ? false,
>      /* If this option is true, the output is indented with newlines for attribute sets and lists */
> -    multiline ? false
> +    multiline ? false,
> +    /* If multiline is enabled, prefix all new lines with this string */
> +    prefix ? ""

Hm, I see. It’s probably okay to have this as an option.
