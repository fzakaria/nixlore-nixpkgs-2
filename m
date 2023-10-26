From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.difference`: init
Date: Thu, 26 Oct 2023 09:56:29 +0000
Message-ID: <259065.rc1372903734@nixpkgs.nixlore.dev>
In-Reply-To: <259065.patch.50df7f977548@nixpkgs.nixlore.dev>
References: <259065@nixpkgs.nixlore.dev> <259065.patch.50df7f977548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259065#discussion_r1372903734
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -639,6 +639,86 @@ rec {
> [...]
> +      # Examples:
> +      # For `difference /foo /foo/bar`, `negativeTreePositiveBase = { bar = "directory"; }`
> +      #   because under the base path of `/foo`, only `bar` from the negative file set is included
> +      # For `difference /foo/bar /foo`, `negativeTreePositiveBase = "directory"`
> +      #   because under the base path of `/foo/bar`, everything from the negative file set is included
> +      # For `difference /foo /bar`, `negativeTreePositiveBase = null`
> +      #   because under the base path of `/foo`, nothing from the negative file set is included
> +      negativeTreePositiveBase =

```suggestion
      negativeTreeWithPositiveBase =
```
