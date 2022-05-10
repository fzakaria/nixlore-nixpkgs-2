From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vyper: relax semantic-version dependency
Date: Tue, 10 May 2022 20:52:40 +0000
Message-ID: <172350.rc869670492@nixpkgs.nixlore.dev>
In-Reply-To: <172350.rc869665353@nixpkgs.nixlore.dev>
References: <172350@nixpkgs.nixlore.dev> <172350.rc869665353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172350#discussion_r869670492
X-GitHub-Login: WolfangAukang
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

This version doesn't support Python 3.10, that's why I set it on disabled. If this was updated to the current version on upstream (which indicates it supports Python 3.10), then would agree on moving it to `meta.broken`.
