From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mprime-primenet: init at 30.19
Date: Sun, 17 Nov 2024 17:43:38 +0000
Message-ID: <242600.rc1845547482@nixpkgs.nixlore.dev>
In-Reply-To: <242600.patch.c34cb0963d91@nixpkgs.nixlore.dev>
References: <242600@nixpkgs.nixlore.dev> <242600.patch.c34cb0963d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242600#discussion_r1845547482
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mprime-primenet/package.nix b/pkgs/by-name/mp/mprime-primenet/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  # tarballs to match the checksums published on mersenne.org
> +  src = tarball;
> +  unpackPhase = ''
> +    cp $src $(echo $src | cut --delimiter=- --fields=2-)
> +  '';
> +
> +  nativeBuildInputs =
> +    lib.optionals stdenv.isLinux [ autoPatchelfHook ]

```suggestion
    lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ]
```
