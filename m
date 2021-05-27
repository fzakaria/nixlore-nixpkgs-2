From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] .github/workflows/dispatch.yml: add slash-command-dispatch
Date: Thu, 27 May 2021 08:12:23 +0000
Message-ID: <124560.c849432803@nixpkgs.nixlore.dev>
In-Reply-To: <124560@nixpkgs.nixlore.dev>
References: <124560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124560#issuecomment-849432803
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR isn't quite ready for review yet but we may as well start discussing the token, it would need to be from a committer with `public_repo, workflow, read:org` scopes.

Using a non-default token is required for:
- `dispatch.yml`: More reliable way of doing `/commands`, also allows us to drop some boilerplate and makes adding other commands simpler. (Would also cut down on GHA usage as the currently each command we add would run it's own CI job for a few seconds on every comment.)
- `rebase.yml`: Using the default github token to push changes doesn't trigger the PR actions (`wait for ofborg`, `editorconfig`, etc). Currently the rebase action works around it by closing the PR with a comment that says the PR should be reopened manually. A non-default token would also unblock rebasing on the same base branch (this has been requested by a few people) without needing additional workarounds.

The `GrahamcOfBorg` bot account is already a committer which would make things simpler. 

~~Alternatively I could make a bot account if someone would add it as a committer.~~

Edit: We'll want to use this token/account for other things (e.g `merge-staging`) so it's best that this account is controlled entirely by the nixos admins.

@domenkozar @grahamc
