From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.21.0
Date: Mon, 22 Nov 2021 12:18:14 +0000
Message-ID: <141212.rc754217211@nixpkgs.nixlore.dev>
In-Reply-To: <141212.patch.4bc8cbaf4a12@nixpkgs.nixlore.dev>
References: <141212@nixpkgs.nixlore.dev> <141212.patch.4bc8cbaf4a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141212#discussion_r754217211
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

I don't know what `patchShebangs` does, but from the name, it might not be necessary.
TinyGo does not run shell scripts itself, although shell scripts do need to be run when building wasi-libc (which must be done while building the tinygo package).
