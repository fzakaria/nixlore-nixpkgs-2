From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Sun, 22 Oct 2023 10:25:16 +0000
Message-ID: <240329.rc1367878427@nixpkgs.nixlore.dev>
In-Reply-To: <240329.patch.62beb3db5bb3@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.patch.62beb3db5bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1367878427
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/animdl/default.nix b/pkgs/applications/video/animdl/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'pycryptodomex = "~=3.14.1"' 'pycryptodomex = "*"' \
> +      --replace 'rich = ">=13.3.1,<13.3.4"' 'rich = "*"' \
> +      --replace 'version = "4.9.1"' 'version = "*"' \
> +      --replace 'comtypes = "~=1.1.11"' ' '
> +  '';

we have a hook called `pythonRelaxDepsHook` which you should use instead of this. grep through nixpkgs for examples
