From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 11:01:56 +0000
Message-ID: <113661.rc649889311@nixpkgs.nixlore.dev>
In-Reply-To: <113661.patch.5a01a2019d00@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.patch.5a01a2019d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r649889311
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -200,6 +200,46 @@ rec {
> [...]
> +
> +     The returned list always has the form `[ [...] sep [...] ... sep [...] ]`
> +     i.e. begins with a list, alternates with separators and ends with a list,
> +     so that the following is true for `res = splitList pred l`:
> +     - `res` has length `2 * k + 1`,
> +       where `k` is the number of elements of `l` that
> +       match `pred`. (ie `splitList pred l`)
> +     - `elemAt res (2 * n)` is always a list,

Maybe add “where `n` is a number smaller than `builtins.div (builtins.length l) 2`. Same for the next property.
