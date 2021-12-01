From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: Don't use GitHub API for PR diff.
Date: Wed, 01 Dec 2021 01:25:31 +0000
Message-ID: <147625.c983193935@nixpkgs.nixlore.dev>
In-Reply-To: <147625@nixpkgs.nixlore.dev>
References: <147625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147625#issuecomment-983193935
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the reason we don't just fix all editorconfig issues in this repository and then just always check all files? As far as I remember there weren't too many

Yeah, this would be easier but we don't want to start failing every PR because one bit of whitespace slipped in, e.g because it was pushed straight to master or reintroduced via a reverted PR. We may be able to do this in the future (required checks, protected branches, merge bots, etc) but I don't see that it is feasible at the moment.

> The better solution is probably to add a [CI skip] check and call it a day

This would likely be easier to do. IIRC Github handles it automatically for `push` and `pull_request` events but we use `pull_request_target` so we don't need to approve and then re-approve subsequent action runs on PRs from first time contributors to this repo (of which I discovered there are actually a lot of).

If you like I'm happy to do it myself but I probably won't get around to it for a few days.
