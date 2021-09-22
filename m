From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Wed, 22 Sep 2021 15:57:04 +0000
Message-ID: <138178.rc714088271@nixpkgs.nixlore.dev>
In-Reply-To: <138178.rc714083100@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev> <138178.rc714083100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#discussion_r714088271
X-GitHub-Login: flokli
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

This PR doesn't change anything for non-NixOS.

As already discussed in https://github.com/NixOS/nixpkgs/pull/111194#issuecomment-924017277, let's not introduce another path convention here.

Using `/run/nss-modules` is no problem on NIxOS, and symmetrical with how it's done for OpenGL drivers.

We can talk about how it can be solved for non-NixOS in a followup. As written there, it's probably a bad idea to have Nix manage NSS modules in first place, but we should load those provided by the distro (as they're considered system configuration).
