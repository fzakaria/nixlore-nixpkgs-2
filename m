From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfi: switch source to INRIA GitLab
Date: Wed, 13 Sep 2023 19:53:02 +0000
Message-ID: <254832.rc1325010414@nixpkgs.nixlore.dev>
In-Reply-To: <254832.rc1324498473@nixpkgs.nixlore.dev>
References: <254832@nixpkgs.nixlore.dev> <254832.rc1324498473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254832#discussion_r1325010414
X-GitHub-Login: 7c6f434c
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

Actually I missed a very good point of your proposal: a conditional has other benefits (e.g. auto-updates would happen even if suboptimally, and can get fixed on top of the update PR). I do think that a more localised mess could be devised though, let me try.
