From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.bayespy: Fix tests
Date: Sat, 09 Jul 2022 12:58:45 +0000
Message-ID: <180667.rc917265014@nixpkgs.nixlore.dev>
In-Reply-To: <180667.patch.55d3af25beb3@nixpkgs.nixlore.dev>
References: <180667@nixpkgs.nixlore.dev> <180667.patch.55d3af25beb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180667#discussion_r917265014
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bayespy/default.nix b/pkgs/development/python-modules/bayespy/default.nix
> @@ -15,12 +15,25 @@ buildPythonPackage rec {
> [...]
>    };
>  
> -  checkInputs = [ pytest nose glibcLocales ];
> +  patches = [
> +    # Change from scipy to locally defined epsilon
> +    # https://github.com/bayespy/bayespy/pull/126
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/bayespy/bayespy/pull/126.patch";

In the case of a PR that's been merged it's usually best to use the merge-commit from the PR. In this case https://github.com/bayespy/bayespy/commit/9be53bada763e19c2b6086731a6aa542ad33aad0.patch would be the url to use. In theory PRs can be mutated whereas commits should be immutable.

It's also nice to give patches names, in this case I would use `name = "locally-defined-epsilon.patch";`.
