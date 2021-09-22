From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Wed, 22 Sep 2021 16:23:53 +0000
Message-ID: <138178.rc714111158@nixpkgs.nixlore.dev>
In-Reply-To: <138178.rc714083100@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev> <138178.rc714083100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#discussion_r714111158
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
> ++        const char *nix_glibc_nss_path = "/run/nss-modules/lib/";

I still think it is. I have to special case the opengl drivers in tools like `nix-user-chroot`.
Also you are repeating that we should use the native libs in other distro - this is actually not possible without processing ldconfig. I opened up https://github.com/NixOS/nixpkgs/pull/138965
