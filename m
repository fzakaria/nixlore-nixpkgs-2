From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broot: 1.6.6 -> 1.7.1
Date: Mon, 15 Nov 2021 17:03:01 +0000
Message-ID: <146128.rc749519685@nixpkgs.nixlore.dev>
In-Reply-To: <146128.patch.d25def1a8472@nixpkgs.nixlore.dev>
References: <146128@nixpkgs.nixlore.dev> <146128.patch.d25def1a8472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146128#discussion_r749519685
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/broot/default.nix b/pkgs/tools/misc/broot/default.nix
> @@ -9,27 +9,30 @@
> [...]
>      makeWrapper
>      pkg-config
>    ];
>  
> -  buildInputs = [ libgit2 oniguruma ] ++ lib.optionals stdenv.isDarwin [
> +  buildInputs = [ libgit2 oniguruma ] ++ (with xorg; [
> +    libxcb
> +  ]) ++ lib.optionals stdenv.isDarwin [

please inherit libxcb inside `all-packages.nix`
Also, are you sure libxcb is needed on darwin too?

```suggestion
  buildInputs = [ libgit2 libxcb oniguruma ] ++ lib.optionals stdenv.isDarwin [
```
