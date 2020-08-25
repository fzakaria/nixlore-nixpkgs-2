From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: pending-{set,clear}
Date: Tue, 25 Aug 2020 07:13:00 +0000
Message-ID: <96056.rc476226506@nixpkgs.nixlore.dev>
In-Reply-To: <96056.patch.63f2a6dfdf74@nixpkgs.nixlore.dev>
References: <96056@nixpkgs.nixlore.dev> <96056.patch.63f2a6dfdf74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96056#discussion_r476226506
X-GitHub-Login: cole-h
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

A bit late, but I think this should be packaged in Nixpkgs and used from there, so there's less of a chance of something happening to the release (either being removed somehow, or being re-uploaded with the ability to exfiltrate the `$GITHUB_TOKEN`, etc.). Seems wrong to me that we fetch from a URL we have no control over, when we use hashes basically everywhere in Nixpkgs to mostly guard against bad actors ("TOFU" notwithstanding).

The `$GITHUB_TOKEN` token has some potentially-abusable permissions in the worst case (https://docs.github.com/en/actions/configuring-and-managing-workflows/authenticating-with-the-github_token#permissions-for-the-github_token), such as r/w to issues, PRs, and projects.

(I'm no expert on GitHub nor its APIs, so maybe this isn't a problem?)
