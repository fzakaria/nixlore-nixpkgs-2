From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linode-cli: add updateScript
Date: Tue, 21 Sep 2021 21:21:28 +0000
Message-ID: <138547.rc713428397@nixpkgs.nixlore.dev>
In-Reply-To: <138547.rc713425968@nixpkgs.nixlore.dev>
References: <138547@nixpkgs.nixlore.dev> <138547.rc713425968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138547#discussion_r713428397
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/update.sh b/pkgs/tools/virtualization/linode-cli/update.sh
> @@ -0,0 +1,30 @@
> [...]
> +
> +cd "$(dirname "$0")"
> +
> +SPEC_VERSION=$(curl -s https://www.linode.com/docs/api/openapi.yaml | yq eval '.info.version' -)
> +
> +SPEC_SHA256=$(nix-prefetch-url --quiet https://raw.githubusercontent.com/linode/linode-api-docs/v${SPEC_VERSION}/openapi.yaml)
> +
> +LATEST_VERSION=$(curl -s -u ":${GITHUB_TOKEN}" \

Thanks. Will fix.
