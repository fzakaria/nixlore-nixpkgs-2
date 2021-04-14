From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 14 Apr 2021 03:31:30 +0000
Message-ID: <117881.rc612912341@nixpkgs.nixlore.dev>
In-Reply-To: <117881.rc612803158@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.rc612803158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r612912341
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.6.nix b/pkgs/development/compilers/julia/1.6.nix
> @@ -0,0 +1,199 @@
> [...]
> +# Ensure dependencies from Nixpkgs are equal or greater to vendored versions.
> +assert lib.versionAtLeast (lib.strings.getVersion gmp) "6.2.0";
> +assert lib.versionAtLeast curl.version "7.73.0";
> +assert lib.versionAtLeast libgit2.version "1.1.0";
> +assert lib.versionAtLeast libnghttp2.version "1.41.0";
> +assert lib.versionAtLeast libssh2.version "1.9.0";
> +# Nixpkgs is currently behind Julia here.
> +#assert lib.versionAtLeast mbedtls.version "2.24.0";

Julia uses v2.24.0 upstream, you are more than welcome to bump it for Nixpkgs. Hopefully it is just a two line change and there are no breakages elsewhere.
