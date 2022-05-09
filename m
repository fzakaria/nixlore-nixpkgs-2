From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] arrow-cpp: 7.0.0 -> 8.0.0
Date: Mon, 09 May 2022 14:52:20 +0000
Message-ID: <171874.rc868103880@nixpkgs.nixlore.dev>
In-Reply-To: <171874.rc867524469@nixpkgs.nixlore.dev>
References: <171874@nixpkgs.nixlore.dev> <171874.rc867524469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171874#discussion_r868103880
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
> @@ -1,11 +1,28 @@
> [...]
> +  format = "setuptools";
>  
>    disabled = pythonOlder "3.7";
>  
> +  preBuild = ''
> +    # unused
> +    rm pyproject.toml
> +  '';

It's because the pypi version's pyproject.toml violates the `[project]` key's schema. I'll add in the patch that fixes it.
