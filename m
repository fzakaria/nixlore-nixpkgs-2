From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkerd: add updateScript
Date: Sun, 03 Oct 2021 14:06:55 +0000
Message-ID: <140286.rc720834320@nixpkgs.nixlore.dev>
In-Reply-To: <140286.patch.f6e0602096d7@nixpkgs.nixlore.dev>
References: <140286@nixpkgs.nixlore.dev> <140286.patch.f6e0602096d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140286#discussion_r720834320
X-GitHub-Login: SuperSandro2000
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

Only this part is different, right? Can we somehow dedupe the other parts of the script?
