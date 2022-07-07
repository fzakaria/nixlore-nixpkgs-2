From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add "check cherry-picks" github action
Date: Thu, 07 Jul 2022 15:21:31 +0000
Message-ID: <172098.rc916001735@nixpkgs.nixlore.dev>
In-Reply-To: <172098.patch.fbad66daa54d@nixpkgs.nixlore.dev>
References: <172098@nixpkgs.nixlore.dev> <172098.patch.fbad66daa54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172098#discussion_r916001735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/check-cherry-picks.sh b/maintainers/scripts/check-cherry-picks.sh
> @@ -0,0 +1,91 @@
> [...]
> +  fi
> +  git rev-list --max-count=1 --format=medium "$new_commit_sha"
> +  echo "-------------------------------------------------"
> +
> +  original_commit_sha=$(
> +    git rev-list --max-count=1 --format=format:%B "$new_commit_sha" \
> +    | egrep -i -m1 "cherry.*[0-9a-f]{40}" \
> +    | egrep -oi -m1 '[0-9a-f]{40}'

```suggestion
    | grep -Ei -m1 "cherry.*[0-9a-f]{40}" \
    | grep -Eoi -m1 '[0-9a-f]{40}'
```
egrep is deprecated
