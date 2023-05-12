From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: move to python-modules
Date: Fri, 12 May 2023 13:56:46 +0000
Message-ID: <231252.rc1192414824@nixpkgs.nixlore.dev>
In-Reply-To: <231252.rc1190872841@nixpkgs.nixlore.dev>
References: <231252@nixpkgs.nixlore.dev> <231252.rc1190872841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231252#discussion_r1192414824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10158,6 +10158,7 @@ self: super: with self; {
>  
>    qtconsole = callPackage ../development/python-modules/qtconsole { };
>  
> +  qtile-unwrapped = callPackage ../development/python-modules/qtile { };

> Hmm, am I right in thinking that this change would require other changes too?

Yes but those are required anyway to make this change clean.



> If I change those to use `qtile` instead, will they use the top-level `qtile` or python-module `qtile`?

toplevel because the other is python3Packages.qtile or python3.pkgs.qtile.

> Or can they remain unchanged due to the alias `qtile-unwrapped = python3.pkgs.qtile;`?

aliases in aliases.nix are forbidden inisde of nixpkgs.
