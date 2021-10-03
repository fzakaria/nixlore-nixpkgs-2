From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkerd: add updateScript
Date: Sun, 03 Oct 2021 14:21:24 +0000
Message-ID: <140286.rc720836198@nixpkgs.nixlore.dev>
In-Reply-To: <140286.rc720834320@nixpkgs.nixlore.dev>
References: <140286@nixpkgs.nixlore.dev> <140286.rc720834320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140286#discussion_r720836198
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/linkerd/update-edge.sh b/pkgs/applications/networking/cluster/linkerd/update-edge.sh
> @@ -0,0 +1,35 @@
> [...]
> +
> +set -eu -o pipefail
> +
> +cd $(dirname "$0")
> +
> +TAG=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} \
> +    --silent https://api.github.com/repos/linkerd/linkerd2/releases | \
> +    jq 'map(.tag_name)' | grep edge | sed 's/["|,| ]//g' | sort -r | head -n1)

No. There are other differences.

Comparing edge and stable:
- API requests are different
- Package names are different (Influences building)
- Version names are different.
- Files to be updated are different (edge.nix and default.nix)

My first attempt was a single script with a channel parameter. Passing an argument at `passthru.updateScript`. I was having problems (permission error, bad paths, etc) by having nested shell script stored at /nix/store that I was not able to workaround. The solution I found was to split the script.
