From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: pending-{set,clear}
Date: Tue, 25 Aug 2020 07:25:03 +0000
Message-ID: <96056.rc476232891@nixpkgs.nixlore.dev>
In-Reply-To: <96056.rc476226506@nixpkgs.nixlore.dev>
References: <96056@nixpkgs.nixlore.dev> <96056.rc476226506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96056#discussion_r476232891
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pending-clear.yml b/.github/workflows/pending-clear.yml
> @@ -0,0 +1,30 @@
> [...]
> +    runs-on: ubuntu-latest
> +    steps:
> +    - name: clear pending status
> +      if: github.repository_owner == 'NixOS' && github.event.check_suite.app.name == 'OfBorg'
> +      env:
> +        GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
> +        GSU_VERSION: "0.5.0"
> +        GSU_URL: "https://github.com/cloudposse/github-status-updater/releases/download"

> The $GITHUB_TOKEN token has some potentially-abusable permissions

Sorry, meant to say it's using `pull_request_target` so the workflow would need to be modified on the base branch.
