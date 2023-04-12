From: "dansbandit" <dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-djvulibre: init at 0.9.0
Date: Wed, 12 Apr 2023 05:17:05 +0000
Message-ID: <220465.rc1163616948@nixpkgs.nixlore.dev>
In-Reply-To: <220465.rc1163545987@nixpkgs.nixlore.dev>
References: <220465@nixpkgs.nixlore.dev> <220465.rc1163545987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220465#discussion_r1163616948
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-djvulibre/default.nix b/pkgs/development/python-modules/python-djvulibre/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    requests
> +    packaging
> +    djvulibre
> +    ];
> +
> +  preConfigure = ''
> +    rm ./djvu/dllpath.py # remove broken test for windows
> +  '';

I tried adding the following but it seems that it still `adding 'djvu/dllpath.py'`. Also I tried to edit the MANIFEST.in but it seems it doesn't have any effect as per https://stackoverflow.com/questions/3596979/manifest-in-ignored-on-python-setup-py-install-no-data-files-installed

```
nativeCheckInputs = [ setuptoolsCheckHook ];

  disabledTestPaths = [
    "djvu/dllpath.py"
  ];
```
