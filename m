From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 15 Jun 2023 02:23:39 +0000
Message-ID: <222981.rc1230345873@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1230345873
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset.nix b/lib/fileset.nix
> @@ -0,0 +1,993 @@
> [...]
> +
> +    getInfluenceBase (fileFilter (file: false) ./.)
> +    => ./.
> +
> +    getInfluenceBase (union ./Makefile ../default.nix)
> +    => ../.
> +  */
> +  getInfluenceBase = maybeFileset:

```suggestion
  commonPathPrefix = maybeFileset:
```

```suggestion
  commonRoot = maybeFileset:
```

I know what you mean from the descriptions, but "influence base" is not a helpful name.
