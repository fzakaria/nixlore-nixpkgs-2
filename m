From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.difference`: init
Date: Wed, 25 Oct 2023 18:31:22 +0000
Message-ID: <259065.rc1372167940@nixpkgs.nixlore.dev>
In-Reply-To: <259065.rc1369885196@nixpkgs.nixlore.dev>
References: <259065@nixpkgs.nixlore.dev> <259065.rc1369885196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259065#discussion_r1372167940
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -638,4 +638,66 @@ rec {
> [...]
> +        # TODO: Have a `lib.lists.commonPrefixLength` function such that we don't need the list allocation from commonPrefix here
> +        length (
> +          commonPrefix
> +            fileset1._internalBaseComponents
> +            fileset2._internalBaseComponents
> +        );
> +
> +      # The filesetTree's need to have the same base path in order to be able to compute the difference between them.

Hmm not sure what you mean here. If the root of the second argument is unrelated (e.g. `difference /foo /bar`), then no files inside `/foo` match `/bar`, meaning nothing gets subtracted, so the result is `/foo`. And that should be expected.
