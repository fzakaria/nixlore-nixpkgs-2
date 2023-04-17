From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/haskell/merge-and-open-pr: only push haskell-updates
Date: Mon, 17 Apr 2023 10:30:39 +0000
Message-ID: <226439.rc1168490922@nixpkgs.nixlore.dev>
In-Reply-To: <226439.patch.db3936d9da38@nixpkgs.nixlore.dev>
References: <226439@nixpkgs.nixlore.dev> <226439.patch.db3936d9da38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226439#discussion_r1168490922
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/merge-and-open-pr.sh b/maintainers/scripts/haskell/merge-and-open-pr.sh
> @@ -53,6 +53,10 @@ if ! gh auth status 2>/dev/null ; then
>    die "You must setup the \`gh\` command.  Run \`gh auth login\`."
>  fi
>  
> +# Make sure this is configured before we start doing anything
> +push_remote="$(git config branch.haskell-updates.pushRemote \
> +  || die "branch.haskell-updates.pushRemote is not configured")"

Could you add the literal git cli command you use to set `branch.haskell-updates.pushRemote` here in this error message?

Other than that, this LGTM! Thanks!
