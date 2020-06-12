From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: don't use optimizations on Darwin
Date: Fri, 12 Jun 2020 09:37:46 +0000
Message-ID: <90174.rc439315394@nixpkgs.nixlore.dev>
In-Reply-To: <90174.patch.458eaaa442f0@nixpkgs.nixlore.dev>
References: <90174@nixpkgs.nixlore.dev> <90174.patch.458eaaa442f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90174#discussion_r439315394
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -139,10 +140,11 @@ let
> [...]
>  
>    configureFlags = [
> -    "--enable-optimizations"
>      "--enable-shared"
>      "--with-threads"
>      "--enable-unicode=ucs${toString ucsEncoding}"
> +  ] ++ optionals enableOptimizations [
> +    "--enable-optimizations"

We might prefer to avoid Linux rebuilds on staging-next by keeping the flag order for now.
