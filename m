From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: build offline documentation
Date: Sun, 05 Mar 2023 10:54:16 +0000
Message-ID: <219634.rc1125641841@nixpkgs.nixlore.dev>
In-Reply-To: <219634.patch.1360d4cc5133@nixpkgs.nixlore.dev>
References: <219634@nixpkgs.nixlore.dev> <219634.patch.1360d4cc5133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219634#discussion_r1125641841
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.10.nix b/pkgs/development/compilers/zig/0.10.nix
> @@ -52,7 +53,18 @@ stdenv.mkDerivation rec {
> [...]
> +    ./zig2 build-exe ./doc/docgen.zig
> +    ./docgen ./zig2 ./doc/langref.html.in ./langref.html
> +  '';
> +
>    doCheck = true;
> +
> +  postInstall = ''
> +    install -D -m644 -t $out/share/doc/$name/html ./langref.html

```suggestion
    install -Dm644 -t $doc/share/doc/${pname}-${version}/html ./langref.html
```
