From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Blas/Lapack cross fixes
Date: Tue, 07 Jul 2020 17:36:42 +0000
Message-ID: <92412.rc451033018@nixpkgs.nixlore.dev>
In-Reply-To: <92412.patch.f42aa7e1d7ac@nixpkgs.nixlore.dev>
References: <92412@nixpkgs.nixlore.dev> <92412.patch.f42aa7e1d7ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92412#discussion_r451033018
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/fortran-hook.sh b/pkgs/build-support/cc-wrapper/fortran-hook.sh
> @@ -0,0 +1,11 @@
> [...]
> +getTargetRoleWrapper
> +
> +export FC${role_post}=@named_fc@
> +
> +# If unset, assume the default hardening flags.
> +# These are different for fortran.
> +: ${NIX_HARDENING_ENABLE="stackprotector pic strictoverflow relro bindnow"}
> +export NIX_HARDENING_ENABLE

Is this fortran-specific?
