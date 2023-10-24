From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.difference`: init
Date: Tue, 24 Oct 2023 09:37:49 +0000
Message-ID: <259065.rc1369885196@nixpkgs.nixlore.dev>
In-Reply-To: <259065.patch.50df7f977548@nixpkgs.nixlore.dev>
References: <259065@nixpkgs.nixlore.dev> <259065.patch.50df7f977548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259065#discussion_r1369885196
X-GitHub-Login: roberth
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

```suggestion
      # The filesetTree's need to have the same base path in order to be able to compute the difference between them.
      # Technically an unrelated root in the second, negative argument could be considered not to match any files in
      # the first argument, but users would be clueless as to why their filter doesn't work.
```
