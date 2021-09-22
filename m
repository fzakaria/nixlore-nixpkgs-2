From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add updateScript
Date: Wed, 22 Sep 2021 02:16:57 +0000
Message-ID: <138817.rc713540544@nixpkgs.nixlore.dev>
In-Reply-To: <138817.patch.000ae6712876@nixpkgs.nixlore.dev>
References: <138817@nixpkgs.nixlore.dev> <138817.patch.000ae6712876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138817#discussion_r713540544
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/update.sh b/pkgs/applications/networking/cluster/k3s/update.sh
> @@ -0,0 +1,59 @@
> [...]
> +
> +cd $(dirname "${BASH_SOURCE[0]}")
> +
> +LATEST_TAG_RAWFILE=$(mktemp)
> +curl --silent ${GITHUB_TOKEN:+"-u \":$GITHUB_TOKEN\""} \
> +    https://api.github.com/repos/k3s-io/k3s/releases/latest > ${LATEST_TAG_RAWFILE}
> +
> +LATEST_TAG_NAME=$(cat ${LATEST_TAG_RAWFILE} | jq -r '.tag_name')

totally ignorable, but the cat can be removed via using `jq -r '.tag_name' ${LATEST_TAG_RAWFILE}` instead.
This applies to a few other `jq` invocations too.
