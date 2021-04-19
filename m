From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Mon, 19 Apr 2021 12:36:41 +0000
Message-ID: <117881.rc615808849@nixpkgs.nixlore.dev>
In-Reply-To: <117881.rc612833772@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.rc612833772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r615808849
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.0.nix b/pkgs/development/compilers/julia/1.0.nix
> @@ -1,211 +1,154 @@
> [...]
> -    sha256 = "1jcbxb8jx5wlcixzf6n5dca2rcfx6mlcms1k2rl5gp67ay3bix43";
> -  };
> -  version = "${majorVersion}.${minorVersion}.${maintenanceVersion}";
> -in
> -
> -stdenv.mkDerivation rec {
> +  # Pre-1.6.x Julia is not compatible with libgit2 1.x, use an earlier version.
> +  libgit2 = pkgs.libgit2.overrideAttrs (oldAttrs: rec {

Splicing is the dark magic that ensures packages used in nativeBuildInputs are compiled for the build machine whereas buildInputs are compiled for the host machine.

Source for "it breaks splicing": #117053 Well actually it does not break it, but it has complex, unintended effects.

I think shadowing is fine. You can also do `let my_awesome_libgit2 = ... in ... my_awesome_libgit2`
