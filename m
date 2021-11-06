From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-aggregator: 1.8.1 -> 2.10, fix build
Date: Sat, 06 Nov 2021 13:05:26 +0000
Message-ID: <144808.c962448919@nixpkgs.nixlore.dev>
In-Reply-To: <144808@nixpkgs.nixlore.dev>
References: <144808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144808#issuecomment-962448919
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Found the issue. This works with rebased master at [ea8596e](https://github.com/NixOS/nixpkgs/commit/ea8596e4de61b1d97227569f1b8da89bd8ddde8c):
> 
> ```diff
> diff --git a/pkgs/development/tools/git-aggregator/default.nix b/pkgs/development/tools/git-aggregator/default.nix
> index e0e9d61001c..9b2465366f6 100644
> --- a/pkgs/development/tools/git-aggregator/default.nix
> +++ b/pkgs/development/tools/git-aggregator/default.nix
> @@ -26,9 +26,11 @@ python3Packages.buildPythonApplication rec {
>    ];
> 
>    preCheck = ''
> -    export HOME=`mktemp -d`
> +    export HOME="$(mktemp -d)"
>      git config --global user.name John
>      git config --global user.email john@localhost
> +    git config --global init.defaultBranch master
> +    git config --global pull.rebase false
>    '';
> 
>    meta = with lib; {
> ```
> 
> The issue was the `defaultBranch` on my previous patch. It should be `master`.

sounds like good future-proofing. I'm also going to report upstream.
