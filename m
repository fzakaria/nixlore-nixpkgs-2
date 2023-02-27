From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opentracker: add overridable build flags
Date: Mon, 27 Feb 2023 23:21:40 +0000
Message-ID: <156795.rc1119416062@nixpkgs.nixlore.dev>
In-Reply-To: <156795.patch.78de9cd7c39a@nixpkgs.nixlore.dev>
References: <156795@nixpkgs.nixlore.dev> <156795.patch.78de9cd7c39a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156795#discussion_r1119416062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/opentracker/update.sh b/pkgs/applications/networking/p2p/opentracker/update.sh
> @@ -0,0 +1,49 @@
> [...]
> +git -C "$git_dir" fetch origin "$git_branch"
> +
> +# use latest commit before today, we should not call the version *today*
> +# because there might still be commits coming
> +# use the day of the latest commit we picked as version
> +new_rev=$(git -C "$git_dir" log -n 1 --format='format:%H' --before="${today}T00:00:00Z" "origin/$git_branch")
> +new_version="unstable-$(git -C "$git_dir" log -n 1 --format='format:%cs' "$new_rev")"
> +info "latest commit before $today: $new_rev"

We don't need to do this extra work and it also does not really matter.
