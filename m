From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: move to python-modules
Date: Thu, 11 May 2023 10:30:45 +0000
Message-ID: <231252.rc1190969559@nixpkgs.nixlore.dev>
In-Reply-To: <231252.rc1190872841@nixpkgs.nixlore.dev>
References: <231252@nixpkgs.nixlore.dev> <231252.rc1190872841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231252#discussion_r1190969559
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10158,6 +10158,7 @@ self: super: with self; {
>  
>    qtconsole = callPackage ../development/python-modules/qtconsole { };
>  
> +  qtile-unwrapped = callPackage ../development/python-modules/qtile { };

Hmm, am I right in thinking that this change would require other changes too? For instance in [qtile/wrapper.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/qtile/wrapper.nix) and [qtile-extras/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/qtile-extras/default.nix). Those files use `qtile-unwrapped`. If I change those to use `qtile` instead, will they use the top-level `qtile` or python-module `qtile`? Or can they remain unchanged due to the alias `qtile-unwrapped = python3.pkgs.qtile;`?
