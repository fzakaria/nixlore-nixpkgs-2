From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbear: expose optional scp support
Date: Sun, 29 Aug 2021 03:05:30 +0000
Message-ID: <136006.rc697947421@nixpkgs.nixlore.dev>
In-Reply-To: <136006.patch.cb49b9265913@nixpkgs.nixlore.dev>
References: <136006@nixpkgs.nixlore.dev> <136006.patch.cb49b9265913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136006#discussion_r697947421
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dropbear/default.nix b/pkgs/tools/networking/dropbear/default.nix
> @@ -12,24 +31,35 @@ stdenv.mkDerivation rec {
> [...]
> -    ./pass-path.patch
> -  ];
> -
> -  buildInputs = [ zlib ] ++ lib.optionals enableStatic [ glibc.static zlib.static ];
> +  postInstall = lib.optionalString enableSCP ''
> +    pushd $out/bin
> +    ln -s scp dbscp
> +    popd

```suggestion
    ln -s scp $out/bin/dbscp
```
