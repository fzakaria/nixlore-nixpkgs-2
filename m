From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Wed, 22 Sep 2021 16:24:26 +0000
Message-ID: <138178.rc714111618@nixpkgs.nixlore.dev>
In-Reply-To: <138178.patch.82c748b8f954@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev> <138178.patch.82c748b8f954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#discussion_r714111618
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/0001-nss_module.c-try-loading-NSS-modules-from-run-nss-mo.patch b/pkgs/development/libraries/glibc/0001-nss_module.c-try-loading-NSS-modules-from-run-nss-mo.patch
> @@ -0,0 +1,51 @@
> [...]
> ++      {
> ++        const char *nix_glibc_nss_path = "/run/nss-modules/lib/";
> ++        char shlib_path[1024];
> ++        size_t shlib_pathlen = strlen(nix_glibc_nss_path) + strlen(shlib_name);
> ++
> ++        if (shlib_pathlen < sizeof (shlib_path))
> ++          {
> ++            __stpcpy (__stpcpy (&shlib_path[0], nix_glibc_nss_path), shlib_name);

This should be 2 x memcpy instead as we already calculate the string length before.
