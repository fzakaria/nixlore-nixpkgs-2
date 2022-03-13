From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: refactor scripts
Date: Sun, 13 Mar 2022 21:31:54 +0000
Message-ID: <163969.rc825506718@nixpkgs.nixlore.dev>
In-Reply-To: <163969.rc825458011@nixpkgs.nixlore.dev>
References: <163969@nixpkgs.nixlore.dev> <163969.rc825458011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163969#discussion_r825506718
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -75,45 +75,44 @@ if [[ -z ${provider} ]]; then
> [...]
> -  # of a given owner, repo and rev, fetch the tarball and return the output of
> -  # `nix-prefetch-url`
> -  local owner=$1
> -  local repo=$2
> -  local rev=$3
> -  nix-prefetch-url --unpack "https://github.com/${owner}/${repo}/archive/${rev}.tar.gz"
> +generate_hash() {
> +  nix-prefetch -I nixpkgs=../../../../.. \

https://github.com/NixOS/nixpkgs/blob/ad826d3b93b9f2d069beeb3c259d192146309ec3/pkgs/applications/networking/cluster/terraform-providers/update-provider#L2

Needs to be set for `nix-shell` as well. Could probably be handled in there, either `nix-shell` exports the `nixpkgs` that is set manually for the shebang or maybe exports it automatically if it detects that it is in a repo? e.g. `#! nix-shell -I nixpkgs=$REPO_TOP`.

Switched to use `git rev-parse --show-toplevel`.
