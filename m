From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.21.0
Date: Mon, 22 Nov 2021 13:34:30 +0000
Message-ID: <141212.rc754284053@nixpkgs.nixlore.dev>
In-Reply-To: <141212.rc754217211@nixpkgs.nixlore.dev>
References: <141212@nixpkgs.nixlore.dev> <141212.rc754217211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141212#discussion_r754284053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -1,64 +1,74 @@
> [...]
>  
> -  prePatch = ''
> +  # We need to set GOROOT to import and compile
> +  # standard go libraries with tinygo
> +  allowGoReference = true;
> +
> +  postPatch = ''
> +    patchShebangs lib/wasi-libc

It patches the shebang of https://github.com/WebAssembly/wasi-libc/blob/ad5133410f66b93a2381db5b542aad5e0964db96/libc-top-half/musl/tools/install.sh to the path of bash in the nix store.

also the path should probably be

```suggestion
    patchShebangs lib/wasi-libc/libc-top-half/musl/tools/install.sh
```
