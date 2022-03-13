From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: refactor scripts
Date: Sun, 13 Mar 2022 14:37:31 +0000
Message-ID: <163969.rc825458011@nixpkgs.nixlore.dev>
In-Reply-To: <163969.patch.8049d4a33015@nixpkgs.nixlore.dev>
References: <163969@nixpkgs.nixlore.dev> <163969.patch.8049d4a33015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163969#discussion_r825458011
X-GitHub-Login: zimbatm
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

a general thought that doesn't have to be addressed: ../ are pretty bad to code re-org as they're hard to grep. It would be nice if there was an env var that points to the repo root.
