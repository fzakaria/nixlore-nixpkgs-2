From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlite-utils: 3.19 -> 3.22
Date: Tue, 11 Jan 2022 18:36:43 +0000
Message-ID: <154316.c1010250331@nixpkgs.nixlore.dev>
In-Reply-To: <154316@nixpkgs.nixlore.dev>
References: <154316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154316#issuecomment-1010250331
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could target master, it's only a few rebuilds

```
# finding the common merge base will avoid pinging all CODEOWNERs
common=$(git merge-base origin/master origin/staging)
git rebase --onto=$common HEAD~1 # or however many commits you want to pull
git push .. ... --force
```
then change the base branch in the github PR from `staging` -> `master`

See https://nixos.org/nixpkgs/manual/#submitting-changes-staging-branch for more details on staging branch
