From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Thu, 03 Aug 2023 19:06:01 +0000
Message-ID: <245623.rc1283608318@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1283608318
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  Example:
> +    # Import the current directory into the store but only include files under ./src
> +    toSource { root = ./.; fileset = ./src; }
> +    => "/nix/store/...-source"
> +
> +    # The file set coerced from path ../foo could contain files outside the root ./., which is not allowed
> +    toSource { root = ./.; fileset = ../foo; }

```suggestion
    toSource { root = ./foo; fileset = ./bar; }
```

Found by @infinisil :rocket:
