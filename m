From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.21.0
Date: Mon, 22 Nov 2021 13:58:39 +0000
Message-ID: <141212.rc754303671@nixpkgs.nixlore.dev>
In-Reply-To: <141212.rc754217211@nixpkgs.nixlore.dev>
References: <141212@nixpkgs.nixlore.dev> <141212.rc754217211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141212#discussion_r754303671
X-GitHub-Login: aykevl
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

I suspect we don't use that file. Certainly not at runtime (see https://github.com/NixOS/nixpkgs/pull/141212#discussion_r754227119) but probably not at build time either. Patching it won't hurt either so :shrug:
