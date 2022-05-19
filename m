From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Thu, 19 May 2022 00:43:47 +0000
Message-ID: <161098.rc876489878@nixpkgs.nixlore.dev>
In-Reply-To: <161098.rc873620145@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.rc873620145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r876489878
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -217,6 +251,7 @@ let
>      downloadPage = str;
>      changelog = either (listOf str) str;
>      license = either (listOf lib.types.attrs) (either lib.types.attrs str);
> +    sourceProvenance = either (listOf lib.types.attrs) (either lib.types.attrs str);

> I don't know.

@risicle, if you don't have a reason to want the `str` option here, please consider dropping it.

The point of this PR is to enable automated checking.  I can't help but imagine that some joker is going to write:

```
sourceProvenance = "I dunno";
```

... which might actually be worse than the current situation.

> leave this PR as it is (perhaps as a "relic") and for others to create their own competing PRs

It is much easier to add more options later than to remove options.
