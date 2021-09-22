From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimpager: supply runtimeShell to Makefile
Date: Wed, 22 Sep 2021 19:52:40 +0000
Message-ID: <138985.rc714262185@nixpkgs.nixlore.dev>
In-Reply-To: <138985.rc714258250@nixpkgs.nixlore.dev>
References: <138985@nixpkgs.nixlore.dev> <138985.rc714258250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138985#discussion_r714262185
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vimpager/build.nix b/pkgs/tools/misc/vimpager/build.nix
> @@ -18,6 +19,10 @@ stdenv.mkDerivation {
>      rev    = version;
>    };
>  
> +  postPatch = lib.optionalString (version != "2.06") ''

I'm open to changing this however you'd like to suggest, it's just a bit of a messy situation because...
- 2.06 was the last tagged release of vimpager from 2015, and is like 400 commits behind master
- `2.07` doesn't exist and idk seems more likely if a release ever happens again it'd be a `3.0`?
- `vimpager-latest` is a more up-to-date derivation using a semi-recent git commit
- build.nix is used as a common builder for both
- `version` can be either `2.06` or a git rev/hash

An alternative might be to add the patch in an `.overrideAttrs` in latest.nix instead?
