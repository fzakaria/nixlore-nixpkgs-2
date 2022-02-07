From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.websockets: disable time-sentitive test
Date: Mon, 07 Feb 2022 19:48:19 +0000
Message-ID: <158502.c1031853117@nixpkgs.nixlore.dev>
In-Reply-To: <158502@nixpkgs.nixlore.dev>
References: <158502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158502#issuecomment-1031853117
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind targeting staging-next? it's a little on the high rebuild side

since this change causes over 500 rebuilds, do you mind targeting the staging branch

```
# finding the common merge base will avoid pinging all CODEOWNERs
common=$(git merge-base origin/master origin/staging-next)
git rebase --onto=$common HEAD~1 # or however many commits you want to pull
git push .. ... --force
```
then change the base branch in the github PR from `master` -> `staging-next`

See https://nixos.org/nixpkgs/manual/#submitting-changes-staging-branch for more details on staging branch
