From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 3.19 -> 3.20
Date: Wed, 20 Apr 2022 23:08:53 +0000
Message-ID: <167150.c1104538122@nixpkgs.nixlore.dev>
In-Reply-To: <167150@nixpkgs.nixlore.dev>
References: <167150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167150#issuecomment-1104538122
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, a default bump should probably be applied to staging

since this change causes over 500 rebuilds, do you mind targeting the staging branch

```
# finding the common merge base will avoid pinging all CODEOWNERs
common=$(git merge-base origin/master origin/staging)
git rebase --onto=$common HEAD~1 # or however many commits you want to pull
git push .. ... --force
```
then change the base branch in the github PR from `master` -> `staging`

See https://nixos.org/nixpkgs/manual/#submitting-changes-staging-branch for more details on staging branch
