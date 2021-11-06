From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-aggregator: 1.8.1 -> 2.10, fix build
Date: Sat, 06 Nov 2021 13:17:17 +0000
Message-ID: <144808.c962450526@nixpkgs.nixlore.dev>
In-Reply-To: <144808@nixpkgs.nixlore.dev>
References: <144808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144808#issuecomment-962450526
X-GitHub-Login: legendofmiracles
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

The invalid derivation issue is gone with this patch. Furthermore, with more testing, without the --rebuild switch I can see the real error in the cases where it printed that weird error. I have no idea what was happening, but I'm just glad it's more or less gone now 😄

> Ah, what actually happened in this case is that Nix probably cached the failure.

Impossible due to the --rebuild command

> Culprit appears to be 1c2c055. A git version bump...

That's why the tests are failing, but not why I was not able to build the package.
EDIT: or yes it might actually be, if my branch locally doesn't contain that commit... which indeed seems to be the case
```
$ git branch --contains 1c2c055 | grep $(git rev-parse --abbrev-ref HEAD)
<nothing>
```
