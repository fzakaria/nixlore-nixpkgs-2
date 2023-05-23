From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frida-tools: init at 12.1.2
Date: Tue, 23 May 2023 11:49:19 +0000
Message-ID: <231229.rc1202159557@nixpkgs.nixlore.dev>
In-Reply-To: <231229.patch.d5994dc91c22@nixpkgs.nixlore.dev>
References: <231229@nixpkgs.nixlore.dev> <231229.patch.d5994dc91c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231229#discussion_r1202159557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    mkdir assets;
> +    pushd assets
> +    tar xvf ${devkit}
> +    export FRIDA_CORE_DEVKIT=$(pwd)
> +    popd

```suggestion
    mkdir assets
    pushd assets
    tar xvf ${devkit}
    export FRIDA_CORE_DEVKIT=$PWD
    popd
```
