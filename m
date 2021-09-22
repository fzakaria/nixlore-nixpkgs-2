From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Wed, 22 Sep 2021 15:55:56 +0000
Message-ID: <138178.rc714087225@nixpkgs.nixlore.dev>
In-Reply-To: <138178.rc713501747@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev> <138178.rc713501747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#discussion_r714087225
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/0001-nss_module.c-try-loading-NSS-modules-from-run-nss-mo.patch b/pkgs/development/libraries/glibc/0001-nss_module.c-try-loading-NSS-modules-from-run-nss-mo.patch
> @@ -0,0 +1,51 @@
> [...]
> +
> +     handle = __libc_dlopen (shlib_name);
> ++
> ++    /* After loading from the default locations, try loading from
> ++       /run/nss-modules, to allow loading NixOS-provided NSS modules. */
> ++    if(handle == NULL)
> ++      {
> ++        const char *nix_glibc_nss_path = "/run/nss-modules/";

> Not necessarily, some machines use /lib/x86_64-linux-gnu.
> 
> Personally, I'd rather not have this pull in all of the host machine's modules - I'd prefer to be able to pick and choose which ones are picked up by Nix packages.

How would you do that with this design though?
