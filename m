From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: handle go modules
Date: Mon, 23 Nov 2020 13:49:52 +0000
Message-ID: <104667.rc528715690@nixpkgs.nixlore.dev>
In-Reply-To: <104667.rc528694161@nixpkgs.nixlore.dev>
References: <104667@nixpkgs.nixlore.dev> <104667.rc528694161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104667#discussion_r528715690
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -47,31 +96,41 @@ prefetch_github() {
> [...]
> +  # error message from the logs.
> +  set +e
> +  logs=$(nix-build "$repo_root" -A "terraform-providers.$provider_name.go-modules" 2>&1)
> +  set -e
> +  [[ $logs =~ got:\ +([^\ ]+) ]]
> +  vendorSha256=${BASH_REMATCH[1]}
> +  # Deal with nix unstable
> +  if [[ $vendorSha256 = sha256-* ]]; then

shellcheck doesn't have an opinion on this
