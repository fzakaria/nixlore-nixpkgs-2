From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: warn about use of stdenv.glibc
Date: Sun, 15 May 2022 18:09:30 +0000
Message-ID: <172391.rc873204641@nixpkgs.nixlore.dev>
In-Reply-To: <172391.patch.c1fffdfffb43@nixpkgs.nixlore.dev>
References: <172391@nixpkgs.nixlore.dev> <172391.patch.c1fffdfffb43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172391#discussion_r873204641
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/baudline/default.nix b/pkgs/applications/audio/baudline/default.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
>  
>      cp -r . "$out/libexec/baudline/"
>  
> -    interpreter="$(echo ${stdenv.glibc.out}/lib/ld-linux*)"
> +    interpreter="$(echo ${glibc.out}/lib/ld-linux*)"

```suggestion
    interpreter="$(echo ${stdenv.cc.libc.out}/lib/ld-linux*)"
```
