From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pls: 4.0.3 -> 5.0.0
Date: Mon, 30 May 2022 07:12:20 +0000
Message-ID: <174515.c1140785050@nixpkgs.nixlore.dev>
In-Reply-To: <174515@nixpkgs.nixlore.dev>
References: <174515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174515#issuecomment-1140785050
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you do want to target the staging-next branch:

```
# finding the common merge base will avoid pinging all CODEOWNERs
common=$(git merge-base origin/master origin/staging-next)
git rebase --onto=$common HEAD~1 # or however many commits you want to pull
git push .. ... --force
```
then change the base branch in the github PR from `master` -> `staging-next`

See https://nixos.org/nixpkgs/manual/#submitting-changes-staging-branch for more details on staging branch
