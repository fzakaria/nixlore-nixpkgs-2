From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vyper: relax semantic-version dependency
Date: Tue, 10 May 2022 20:45:31 +0000
Message-ID: <172350.rc869665353@nixpkgs.nixlore.dev>
In-Reply-To: <172350.patch.eee661ba01f0@nixpkgs.nixlore.dev>
References: <172350@nixpkgs.nixlore.dev> <172350.patch.eee661ba01f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172350#discussion_r869665353
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
> @@ -10,18 +23,27 @@ let
> [...]
>  
> +in
>  buildPythonPackage rec {
>    pname = "vyper";
>    version = "0.3.1";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7" || pythonAtLeast "3.10";

I think it is better to move the `pythonAtLeast` to the `meta.broken` instead.

The reason for this is that I think this package will eventually build on Python 3.10 (at least, this is what I expect), while `disabled` is mostly used to mark this as "upstream doesn't give support".
