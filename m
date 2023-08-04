From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Fri, 04 Aug 2023 17:02:38 +0000
Message-ID: <246923.rc1284662851@nixpkgs.nixlore.dev>
In-Reply-To: <246923.rc1284330366@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.rc1284330366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1284662851
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -36,28 +37,35 @@ in {
>            configuration options used for the package.
>          '';
>        };
> +
> +      extraConfig = lib.mkOption {

That would also work of course! `man.conf(5)` shows that it is very tightly specified, so I would not go the way of making a generic format, but rather try to tightly  map `settings` to the file—don't use `freeformType` since we can't know how new fields in `man.conf` will work in the future and the syntax is not uniform today, i.e. `manpath` and `output` use a different syntax.
