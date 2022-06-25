From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regpg: init at 1.11
Date: Sat, 25 Jun 2022 13:08:53 +0000
Message-ID: <178526.rc906679723@nixpkgs.nixlore.dev>
In-Reply-To: <178526.patch.5efa54db61ec@nixpkgs.nixlore.dev>
References: <178526@nixpkgs.nixlore.dev> <178526.patch.5efa54db61ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178526#discussion_r906679723
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/regpg/default.nix b/pkgs/tools/security/regpg/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  src = fetchgit {
> +    url = "https://github.com/fanf2/regpg.git";
> +    rev = "refs/tags/regpg-${version}";
> +    sha256 = "9492edfa89d044c37a72f48e5753c0054fdf7f1100c834c8eadf518ce93d0d1c";
> +    leaveDotGit = true;
> +  };
> +
> +  builder = builtins.toFile "builder.sh" ''

please use the default builder. It has all sorts of niceties that are easy to forget when making your own.
Add git and perl to the path with `nativeBuildInputs = [ git perl ]`
run patchShebang in postPatch and postBuild
etc
