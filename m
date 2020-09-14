From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Improve `generators.toPretty`
Date: Mon, 14 Sep 2020 21:00:52 +0000
Message-ID: <97133.rc488217219@nixpkgs.nixlore.dev>
In-Reply-To: <97133.rc487939618@nixpkgs.nixlore.dev>
References: <97133@nixpkgs.nixlore.dev> <97133.rc487939618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97133#discussion_r488217219
X-GitHub-Login: infinisil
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

See the PR description for an example of `prefix` usage. Though I'm now realizing that this won't work for multiline strings. I'll see if I can make multiline strings work nicely, probably with `builtins.replaceStrings [ "\n" ] ..` or so
