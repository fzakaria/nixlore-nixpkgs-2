From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Fri, 29 Jul 2022 14:24:07 +0000
Message-ID: <170215.rc933326563@nixpkgs.nixlore.dev>
In-Reply-To: <170215.patch.9eafe4319c24@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev> <170215.patch.9eafe4319c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#discussion_r933326563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gnulib/default.nix b/pkgs/development/tools/gnulib/default.nix
> @@ -26,6 +26,17 @@ stdenv.mkDerivation {
> [...]
> +  passthru = {
> +    # This patch is used by multiple other packages (currently:
> +    # gnused, gettext) which contain vendored copies of gnulib.
> +    # Without it, compilation will fail with error messages about
> +    # "__LDBL_REDIR1_DECL" or similar on platforms with longdouble
> +    # redirects (currently powerpc64).  Once all of those other
> +    # packages make a release with a newer gnulib we can drop this
> +    # patch.

Can't we add gnulib to buildInputs and run autoreconf?
