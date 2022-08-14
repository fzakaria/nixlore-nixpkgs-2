From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsasl: 1.10.0 -> 2.0.1
Date: Sun, 14 Aug 2022 21:37:22 +0000
Message-ID: <184190.c1214453653@nixpkgs.nixlore.dev>
In-Reply-To: <184190@nixpkgs.nixlore.dev>
References: <184190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184190#issuecomment-1214453653
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review behaves weirdly, it doesn't seem to build anything but then lists packages as built (it finishes in seconds):

```
 nixpkgs-review pr 184190
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/184190/head:refs/nixpkgs-review/1
$ git worktree add /Users/smancill/.cache/nixpkgs-review/pr-184190-2/nixpkgs 676cc82ff770ffd0e905e19840134757a9722d06
Preparing worktree (detached HEAD 676cc82ff77)
Updating files: 100% (31410/31410), done.
HEAD is now at 676cc82ff77 Merge pull request #186627 from r-ryantm/auto-update/grafana_reporter
$ git merge --no-commit --no-ff d45af719e7c7d0afcbde55ce0db89306805888db
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/smancill/.cache/nixpkgs-review/pr-184190-2/build.nix --log-format bar-with-logs --max-jobs 1

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/184190

3 packages marked as broken and skipped:
libjreen pokerth pokerth-server

9 packages built:
curlFull dico gobby gsasl haskellPackages.gsasl libinfinity mailutils mpop msmtp

error: build log of '/nix/store/bn810llycji5jzi0sgbf42mc8zf6zn3i-curl-7.84.0.drv' is not available
error: build log of '/nix/store/qfmflx4ahgmrq405af6691ag4g8mis49-gsasl-0.3.7.drv' is not available
error: build log of '/nix/store/mmxldigc8n4p730815ax3naqg7i640xq-msmtp-1.8.20.drv' is not available
$ /nix/store/f9vkqzzr2y4s1cw914qd1mcr0adnr3id-nix-2.9.1/bin/nix-shell /Users/smancill/.cache/nixpkgs-review/pr-184190-2/shell.nix
```
