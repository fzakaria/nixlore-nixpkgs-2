From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Improve `generators.toPretty`
Date: Mon, 14 Sep 2020 13:53:20 +0000
Message-ID: <97133.rc487937579@nixpkgs.nixlore.dev>
In-Reply-To: <97133.patch.15c5ba9d28db@nixpkgs.nixlore.dev>
References: <97133@nixpkgs.nixlore.dev> <97133.patch.15c5ba9d28db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97133#discussion_r487937579
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -203,19 +203,24 @@ rec {
>      /* If this option is true, attrsets like { __pretty = fn; val = …; }
>         will use fn to convert val to a pretty printed representation.
>         (This means fn is type Val -> String.) */
> -    allowPrettyValues ? false
> -  }@args: let go = v: with builtins;
> +    allowPrettyValues ? false,
> +    /* If this option is true, the output is indented with newlines for attribute sets and lists */
> +    multiline ? false

should we flip to `true` by default? Makes more sense to me. Since it’s intended to be used in debug output, I don’t see how we could break user expectation if we split to multiline by default.
