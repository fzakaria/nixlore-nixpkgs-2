From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Sun, 17 Jul 2022 21:29:53 +0000
Message-ID: <181821.rc922897876@nixpkgs.nixlore.dev>
In-Reply-To: <181821.rc922875326@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.rc922875326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r922897876
X-GitHub-Login: SuperSandro2000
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

> that would cause unnecessary rebuilds

Thats fine.

> memory issues in apps that don't need it

That wouldn't be that great.

> so I'll probably just add nanopbMalloc to top-level

I don't think we need that. We can just enable that one flag in an override for criterion.
Basically we move the override to top-level and keep the library name so that we do not use the normal library by accident.
