From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages.google_resumable_media: fix tests
Date: Sun, 13 Sep 2020 18:14:29 +0000
Message-ID: <97768.rc487559801@nixpkgs.nixlore.dev>
In-Reply-To: <97768.rc487553195@nixpkgs.nixlore.dev>
References: <97768@nixpkgs.nixlore.dev> <97768.rc487553195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97768#discussion_r487559801
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-crc32c/default.nix b/pkgs/development/python-modules/google-crc32c/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  buildInputs = [ pkgs.crc32c  ];
> +  propagatedBuildInputs = [ cffi ];
> +
> +  preConfigure = ''
> +    export LDFLAGS="-L${pkgs.crc32c}/lib"
> +    export CFLAGS="-I${pkgs.crc32c}/include"
> +  '';
> +

Yeah if you look, the `pythonImportsCheck` also gives the warning:

```
Check whether the following modules can be imported: google_crc32c
/nix/store/avd5d8ypvjfmrsp9q7b2v2cz6bldlbzp-python3.7-google-crc32c-1.0.0/lib/python3.7/site-packages/google_crc32c/__init__.py:29: RuntimeWarning: As the c extension couldn't be imported, `google-crc32c` is using a pure python implementation that is significantly slower. If possible, please configure a c build environment and compile the extension
```

so I suspect this was at no point successfully compiling a _working_ binary, and was always just falling back to the pure python implementation.
