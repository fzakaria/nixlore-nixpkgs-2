From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfi: switch source to INRIA GitLab
Date: Wed, 13 Sep 2023 13:14:41 +0000
Message-ID: <254832.rc1324498473@nixpkgs.nixlore.dev>
In-Reply-To: <254832.patch.667b99047590@nixpkgs.nixlore.dev>
References: <254832@nixpkgs.nixlore.dev> <254832.patch.667b99047590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254832#discussion_r1324498473
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpfi/default.nix b/pkgs/development/libraries/mpfi/default.nix
> @@ -1,23 +1,28 @@
> [...]
> +  src = fetchFromGitLab {
> +    domain = "gitlab.inria.fr";
> +    owner = "mpfi";
> +    repo = "mpfi";
> +
> +    # Apparently there is an upstream off-by-one-commit error in tagging
> +    #rev = version;
> +    rev = "feab26bc54529417af983950ddbffb3a4c334d4f";

Maybe conditionalize this, so future updates won't accidently use the same commit?
