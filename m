From: "PetteriAimonen" <PetteriAimonen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Fri, 12 Aug 2022 05:43:32 +0000
Message-ID: <181821.rc944130314@nixpkgs.nixlore.dev>
In-Reply-To: <181821.rc922875326@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.rc922875326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r944130314
X-GitHub-Login: PetteriAimonen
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

Enabling or disabling `PB_ENABLE_MALLOC` makes no functional difference if the `.proto` or `.options` files do not specify fields to have type `FT_POINTER`. It only has small code size and performance differences.
