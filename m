From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Blas/Lapack cross fixes
Date: Tue, 07 Jul 2020 18:31:01 +0000
Message-ID: <92412.rc451063243@nixpkgs.nixlore.dev>
In-Reply-To: <92412.rc451033018@nixpkgs.nixlore.dev>
References: <92412@nixpkgs.nixlore.dev> <92412.rc451033018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92412#discussion_r451063243
X-GitHub-Login: matthewbauer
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

yeah - fortify & format don't work well in fortran. it's non-fatal, but we shouldn't need to set it.
