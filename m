From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_teams-for-linux:_1.0.53_=E2=86=92_1.0.59,_add_u?= =?utf-8?q?pdateScript?=
Date: Wed, 12 Apr 2023 23:00:15 +0000
Message-ID: <222440.rc1164743609@nixpkgs.nixlore.dev>
In-Reply-To: <222440.patch.5113be658481@nixpkgs.nixlore.dev>
References: <222440@nixpkgs.nixlore.dev> <222440.patch.5113be658481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222440#discussion_r1164743609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/update.sh b/pkgs/applications/networking/instant-messengers/teams-for-linux/update.sh
> @@ -0,0 +1,50 @@
> [...]
> +    outpath="$(nix --extra-experimental-features nix-command eval --json --impure --expr "builtins.fetchGit \"$nixpkgs\"")"
> +
> +    if [ -n "$outpath" ]; then
> +        path="${path/$(echo "$outpath" | jq -r .)/$nixpkgs}"
> +    fi
> +
> +    echo "$path"
> +}

tbh this can just be hardcoded
