From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] lxqt: 0.16.0 -> 0.17.0
Date: Mon, 19 Apr 2021 12:25:57 +0000
Message-ID: <119577.rc615801668@nixpkgs.nixlore.dev>
In-Reply-To: <119577.rc614458536@nixpkgs.nixlore.dev>
References: <119577@nixpkgs.nixlore.dev> <119577.rc614458536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119577#discussion_r615801668
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/obconf-qt/default.nix b/pkgs/desktops/lxqt/obconf-qt/default.nix
> @@ -11,6 +11,7 @@
>  , lxqt-build-tools
>  , openbox
>  , lxqtUpdateScript
> +, perl
>  }:
>  
>  mkDerivation rec {

Defining `-DPERL_LOCATION=...` seems to be helpless.

With the following
``` bash
    cmakeFlagsArray+=(
      -DPERL_EXECUTABLE=${perl}/bin/perl
    )
```
`perl` can be found. But I do not know how to define this only once (for `lxqt-build-tools`) and have it working for every packaging depending on `lxqt-build-tools` without explicitly depending on `perl`.

If I try to add the cmake flag to the array in the setup hook (a bash script), I do not have access to `${perl}`.  If anybody knows how to do it, please tell me.

Maybe I am misunderstanding the suggestions given in this discussion.


> Doing `-DPERL_LOCATION=...` would be ideal.

@SuperSandro2000 why would this be ideal? What is the problem with propagating the dependence on `perl`? In any case `perl` will have to be available for the packages that depend on `lxqt-build-tools`.
