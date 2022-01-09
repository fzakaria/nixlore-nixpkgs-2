From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptoolsCheckHook: deprecate
Date: Sun, 09 Jan 2022 08:44:17 +0000
Message-ID: <124002.rc780751269@nixpkgs.nixlore.dev>
In-Reply-To: <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
References: <124002@nixpkgs.nixlore.dev> <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124002#discussion_r780751269
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bootstrapped-pytest/default.nix b/pkgs/development/python-modules/bootstrapped-pytest/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +    pyparsing
> +    pytest
> +    pytest-forked
> +    pytest-xdist
> +    setuptools-scm
> +    setuptools
> +    toml
> +  ] ++ (lib.optionals isPy27 ( with python2Packages; [

Probably cleaner to make these function parameters (`pkg ? null`). Depending on how one overrides the package set this may fail now I think. E.g., doing some overriding of the `python2Packages` set will not affect the above packages, so they may still use an old version of the source.
