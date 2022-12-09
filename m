From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 10:53:06 +0000
Message-ID: <205190.rc1044329113@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044329113
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +Arguments
> +
> +- :heavy_plus_sign: It's simpler for the end user, as one doesn't need to make sure the path is in a string representation before it can be used
> +  - :heavy_plus_sign: Also `concatStringsSep "/"` might be used to turn a relative list path value into a string, which then breaks for `[]`
> +- :heavy_plus_sign: It doesn't encourage people to do their own path processing and instead use the library
> +  E.g. With lists it would be very easy to just use `lib.lists.init` to get the parent directory, but then it breaks for `.`, represented as `[ ]`
> +- :heavy_plus_sign: `+` is convenient and doesn't work on lists and attribute sets
> +  - :heavy_minus_sign: Shouldn't use `+` anyways, we export safer functions for path manipulation

```suggestion
- :heavy_plus_sign: `+` is convenient and doesn't work on lists and attribute sets.
  - :heavy_minus_sign: Shouldn't use `+` anyways, we export safer functions for path manipulation.
```
