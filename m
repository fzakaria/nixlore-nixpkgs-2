From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.hasPrefix`: init
Date: Thu, 15 Jun 2023 18:03:04 +0000
Message-ID: <237610.rc1231373756@nixpkgs.nixlore.dev>
In-Reply-To: <237610.rc1231262800@nixpkgs.nixlore.dev>
References: <237610@nixpkgs.nixlore.dev> <237610.rc1231262800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237610#discussion_r1231373756
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +173,54 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +  Whether the second path is a prefix of the first path, or equal to it.
> +  Throws an error if the paths don't share the same filesystem root.
> +
> +  Laws:
> +
> +  - Equivalent to whether some subpath exists that can be appended to the first path to get the second path:
> +
> +        hasPrefix p q <-> exists s . append p s == q

I think that's best, overall.

Though personally any of the notation above is fine too. I've finally stopped overriding `\iff` from `<=>` to `<->` in LaTeX :joy:
