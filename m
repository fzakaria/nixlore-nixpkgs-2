From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Sun, 17 Jul 2022 19:09:00 +0000
Message-ID: <181821.rc922883475@nixpkgs.nixlore.dev>
In-Reply-To: <181821.rc922875326@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.rc922875326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r922883475
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -1,26 +1,31 @@
> [...]
>  
>    buildInputs = [
>      boxfort.dev
>      dyncall
>      gettext
>      libcsptr
>      nanomsg
> +    nanopbMalloc

I have considered enabling the flag by default, but that would cause unnecessary rebuilds + potential memory issues in apps that don't need it, so I'll probably just add `nanopbMalloc` to top-level
