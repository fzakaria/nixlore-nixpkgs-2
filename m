From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Mon, 28 Aug 2023 13:19:02 +0000
Message-ID: <245623.rc1307415847@nixpkgs.nixlore.dev>
In-Reply-To: <245623.rc1307254288@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.rc1307254288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1307415847
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +      } -> SourceLike
> +
> +    Example:
> +      # Import the current directory into the store but only include files under ./src
> +      toSource { root = ./.; fileset = ./src; }
> +      => "/nix/store/...-source"
> +
> +      # The file set coerced from path ../foo could contain files outside the root ./., which is not allowed

Ah this needs to be updated to
```suggestion
      # The file set coerced from path ./bar could contain files outside the root ./foo, which is not allowed
```
