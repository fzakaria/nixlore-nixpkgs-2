From: "est31" <est31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 1.13.1 -> 2.1
Date: Mon, 07 Jun 2021 12:46:37 +0000
Message-ID: <126050.rc646553933@nixpkgs.nixlore.dev>
In-Reply-To: <126050.rc646545444@nixpkgs.nixlore.dev>
References: <126050@nixpkgs.nixlore.dev> <126050.rc646545444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126050#discussion_r646553933
X-GitHub-Login: est31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
> @@ -1,5 +1,9 @@
> [...]
> +, lib
> +, fetchFromGitLab
> +, fetchpatch
> +, meson
> +, ninja
>  , pkg-config
>  , gettext
>  , perlPackages

Good point. perl seems to be present since the commit that introduced the file, 67d41efde183d84f967e350e3e75d8f8dedd165d . I'm not sure it was never needed though, as I can't find any perl scripts in the shared-mime-info git repo, neither in 2.1, nor in 0.21 which is the first version added in the commit referenced earlier. I'll remove it and try it out.
