From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortune-mod: create fortuneExtensions
Date: Wed, 05 Oct 2022 20:37:38 +0000
Message-ID: <194516.rc988332415@nixpkgs.nixlore.dev>
In-Reply-To: <194516.patch.2cee8a2a324d@nixpkgs.nixlore.dev>
References: <194516@nixpkgs.nixlore.dev> <194516.patch.2cee8a2a324d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194516#discussion_r988332415
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fortune/extensions/blag-fortune.nix b/pkgs/tools/misc/fortune/extensions/blag-fortune.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  # We use fetchurl instead of fetchFromGitHub because the release pack has some
> +  # special files.
> +  src = fetchgit {
> +    url = "https://notabug.org/PangolinTurtle/BLAG-fortune.git";
> +    rev = "b07fb0312f";
> +    sha256 = "sha256-Fi8o+hd2frBXXfzjwiJC7/2ZjdEc8vJbB7bSh9n3Vx0=";
> +  };

This comment doesn't make sense because the upstream doesn't use GitHub. Also I think you should pull a tag and not a specific revision. If you want to pull a tag, when the package version should be `unstable-YYYY-MM-DD`.
