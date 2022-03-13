From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: refactor scripts
Date: Sun, 13 Mar 2022 17:28:22 +0000
Message-ID: <163969.rc825479989@nixpkgs.nixlore.dev>
In-Reply-To: <163969.rc825458011@nixpkgs.nixlore.dev>
References: <163969@nixpkgs.nixlore.dev> <163969.rc825458011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163969#discussion_r825479989
X-GitHub-Login: Mic92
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

I don't think we have a consistent way of setting environment variables for nixpkgs
