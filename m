From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 14 Apr 2021 01:32:25 +0000
Message-ID: <117881.rc612877452@nixpkgs.nixlore.dev>
In-Reply-To: <117881.rc612833772@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.rc612833772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r612877452
X-GitHub-Login: ghost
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

How much is this style frowned upon? My preference for it is in that it avoids shadowing `libgit2` inside the expression and thus it is less likely that you accidentally refer to the non-overridden version. I am happy to conform with standards though if it really stings your eyes.
