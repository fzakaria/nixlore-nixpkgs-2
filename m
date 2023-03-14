From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Tue, 14 Mar 2023 22:14:11 +0000
Message-ID: <209375.rc1136278080@nixpkgs.nixlore.dev>
In-Reply-To: <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1136278080
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +172,120 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +
> +          forall paths, result = difference paths.
> +            mapAttrs (_: append result.commonPrefix) result.suffix == paths
> +
> +    - The _longest_ common prefix is returned
> +
> +          forall paths, result = difference paths.
> +            ! exists longerPrefix. hasProperPrefix result.commonPrefix longerPrefix && all (hasPrefix longerPrefix) (attrValues paths)

Note that this PR weakly depends on #210423 because of the docs here. The `deconstructPath` function is also duplicated/reusable between these two PRs
