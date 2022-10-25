From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Build `pulumi` binary and packages from source
Date: Tue, 25 Oct 2022 16:20:24 +0000
Message-ID: <196945.rc1004699053@nixpkgs.nixlore.dev>
In-Reply-To: <196945.rc1001091624@nixpkgs.nixlore.dev>
References: <196945@nixpkgs.nixlore.dev> <196945.rc1001091624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196945#discussion_r1004699053
X-GitHub-Login: Trundle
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

Moved to a `preCheck` and enabled tests via `pytest` for the package
