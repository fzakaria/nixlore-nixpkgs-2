From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: Don't use GitHub API for PR diff.
Date: Wed, 01 Dec 2021 02:46:34 +0000
Message-ID: <147625.c983232309@nixpkgs.nixlore.dev>
In-Reply-To: <147625@nixpkgs.nixlore.dev>
References: <147625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147625#issuecomment-983232309
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem, thanks anyway for you work on this.

I'll try to reuse the `$HOME/changed_files` method as that did address another bug. 

> https://docs.github.com/en/actions/managing-workflow-runs/skipping-workflow-runs
>
> - [skip ci]
> - [ci skip]
> - [no ci]
> - [skip actions]
> - [actions skip]
>
> Alternatively, you can end the commit message with two empty lines followed by either skip-checks: true or skip-checks:true.

As this only needs to be implemented for the `editorconfig` check (and I guess we may be able drop it after the formatting PRs are merged) I might just use `[skip editorconfig]`, trying to match all of the github conditions will be a bit tedious and also using a generic `[skip ci]` may be a bit confusing for contributors. `ofborg` has its own behaviour for skipping builds as well just to make it more confusing.

Using a label may also be possible but it's probably not a good idea as it would need to be applied before the PR is opened to avoid the API issue.
