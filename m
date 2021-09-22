From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Wed, 22 Sep 2021 16:42:52 +0000
Message-ID: <138178.rc714126155@nixpkgs.nixlore.dev>
In-Reply-To: <138178.rc713501747@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev> <138178.rc713501747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#discussion_r714126155
X-GitHub-Login: r-burns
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

> How would you do that with this design though?

I would symlink the modules I want into a private dir, which is
* made available at /run/nss-modules/lib via the host OS for multi-user non-NixOS, or
* mounted to /run/nss-modules/lib via nix-user-chroot for single-user non-NixOS (happy to contribute this to nix-user-chroot).

I can't think of any situation where someone would be able to create /nix for their nix installation, but be unable to create /run/nss-modules using the same mechanism.

> Let's leave the discussion on how the situation on non-NixOS can be improved for a followup PR/issue. This doesn't change behaviour on non-NixOS right now.

Whether or not this was your intent, this PR is scratching a big itch for non-NixOS. The path you use for nss-module loading is going to be used on non-NixOS (because it's very useful!) and will be depended on. The choice of path deserves careful consideration IMHO.
