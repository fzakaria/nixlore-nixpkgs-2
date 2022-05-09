From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pydeck: fix build
Date: Mon, 09 May 2022 13:49:37 +0000
Message-ID: <172055.rc868036721@nixpkgs.nixlore.dev>
In-Reply-To: <172055.patch.6df1ed59344f@nixpkgs.nixlore.dev>
References: <172055@nixpkgs.nixlore.dev> <172055.patch.6df1ed59344f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172055#discussion_r868036721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
> @@ -1,11 +1,27 @@
> [...]
>  
>    disabled = pythonOlder "3.7";
>  
> +  preBuild = ''
> +    # unused
> +    rm pyproject.toml
> +  '';
> +

```suggestion
```

Why is this necessary? We shouldn't remove those files just because they are not used currently.
