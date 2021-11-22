From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.21.0
Date: Mon, 22 Nov 2021 12:10:29 +0000
Message-ID: <141212.rc754211545@nixpkgs.nixlore.dev>
In-Reply-To: <141212.patch.4bc8cbaf4a12@nixpkgs.nixlore.dev>
References: <141212@nixpkgs.nixlore.dev> <141212.patch.4bc8cbaf4a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141212#discussion_r754211545
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -1,64 +1,74 @@
> [...]
> +  subPackages = [ "." ];
>  
>    doCheck = false;
>  
> -  prePatch = ''
> +  # We need to set GOROOT to import and compile
> +  # standard go libraries with tinygo
> +  allowGoReference = true;

Technically no, the only thing that's needed is to have the `go` binary in the `$PATH` variable. TinyGo _usually_ figures out the GOROOT from there. But with symlinks and such, it could be mistaken.

If you don't want to set GOROOT, we could implement some way to add support for NixOS here: https://github.com/tinygo-org/tinygo/blob/release/goenv/goenv.go#L279
