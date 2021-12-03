From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: 21.10b0 -> 21.12b0
Date: Fri, 03 Dec 2021 20:53:02 +0000
Message-ID: <148436.r823108731@nixpkgs.nixlore.dev>
In-Reply-To: <148436@nixpkgs.nixlore.dev>
References: <148436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148436#pullrequestreview-823108731
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

normally, this wouldn't be much of an issue, as most python builds are "cheap". However, hydra is currently being crushed by builds right now. Please rebase on staging

```
# finding the common merge base will avoid pinging all CODEOWNERs
common=$(git merge-base origin/master origin/staging)
git rebase --onto=$common HEAD~1 # or however many commits you want to pull
git push .. ... --force
```
then change the base branch in the github PR from `master` -> `staging`

See https://nixos.org/nixpkgs/manual/#submitting-changes-staging-branch for more details on staging branch
