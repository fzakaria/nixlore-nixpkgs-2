From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Mon, 28 Aug 2023 10:43:21 +0000
Message-ID: <245623.rc1307260764@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1307260764
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -0,0 +1,274 @@
> [...]
> +              Make sure to update your Nixpkgs to have a newer version of `lib.fileset`.''
> +      else
> +        value
> +    else if ! isPath value then
> +      if isStringLike value then
> +        throw ''
> +          ${context} "${toString value}" is a string-like value, but it should be a path instead.
> +              Paths in strings are not supported by `lib.fileset`, use `lib.sources` or derivations instead.''

```suggestion
              Paths represented as strings are not supported by `lib.fileset`, use `lib.sources` or derivations instead.''
```
