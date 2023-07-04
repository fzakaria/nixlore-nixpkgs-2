From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add script for checking unstable version strings
Date: Tue, 04 Jul 2023 10:56:36 +0000
Message-ID: <241428.rc1251866855@nixpkgs.nixlore.dev>
In-Reply-To: <241428.patch.a3f7ac51b91e@nixpkgs.nixlore.dev>
References: <241428@nixpkgs.nixlore.dev> <241428.patch.a3f7ac51b91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241428#discussion_r1251866855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/check-unstable-version.sh b/maintainers/scripts/check-unstable-version.sh
> @@ -0,0 +1,107 @@
> [...]
> +}
> +
> +if [[ "$pr" ]]; then
> +    mkWorktree
> +    git fetch --quiet "$nixpkgsRemote" "pull/$pr/head"
> +    mkGitWorktree FETCH_HEAD
> +    cd "$worktree"
> +    mkdir .src

Creating a new worktree takes quite a bit of time on my machines. It would probably be a good idea to have an option to just use the current worktree.
