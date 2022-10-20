From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Build `pulumi` binary and packages from source
Date: Thu, 20 Oct 2022 20:40:13 +0000
Message-ID: <196945.rc1001091624@nixpkgs.nixlore.dev>
In-Reply-To: <196945.patch.9d6738665745@nixpkgs.nixlore.dev>
References: <196945@nixpkgs.nixlore.dev> <196945.patch.9d6738665745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196945#discussion_r1001091624
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
> @@ -1,75 +1,62 @@
> [...]
> +    substituteInPlace setup.py --replace "3.0.0" "${version}"
>    '';
>  
> -  # disabled because tests try to fetch go packages from the net
> -  doCheck = false;
> +  # Verify that the version substitution works
> +  checkPhase = ''
> +    pip show "${pname}" | grep "Version: ${version}" > /dev/null \

Replaced `checkPhase`s should have `runHook preCheck` and `runHook postCheck` at the beginning and end of their bodies respectively.
