From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Tue, 13 Apr 2021 21:58:06 +0000
Message-ID: <117881.rc612803158@nixpkgs.nixlore.dev>
In-Reply-To: <117881.r635056941@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.r635056941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r612803158
X-GitHub-Login: samuela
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

Should we just go ahead and upgrade the nixpkgs version here? I can try upgrading it. What version does julia want vs what does nixpkgs offer?
