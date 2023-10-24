From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.difference`: init
Date: Tue, 24 Oct 2023 09:42:50 +0000
Message-ID: <259065.rc1369891065@nixpkgs.nixlore.dev>
In-Reply-To: <259065.patch.50df7f977548@nixpkgs.nixlore.dev>
References: <259065@nixpkgs.nixlore.dev> <259065.patch.50df7f977548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259065#discussion_r1369891065
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -638,4 +638,66 @@ rec {
>      else
>        # In all other cases it's the rhs
>        rhs;
> +
> +  # Compute the set difference between two file sets.
> +  # The filesets must already be coerced and validated to be in the same filesystem root.
> +  # Type: Fileset -> Fileset -> Fileset
> +  _difference = fileset1: fileset2:

```suggestion
  _difference = positive: negative:
```

```suggestion
  _difference = baseSet: negatingSet:
```

```suggestion
  _difference = fileset: subtrahend:
```
