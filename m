From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: pid1 crash fix
Date: Mon, 13 Dec 2021 11:49:54 +0000
Message-ID: <147354.c992388709@nixpkgs.nixlore.dev>
In-Reply-To: <147354@nixpkgs.nixlore.dev>
References: <147354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147354#issuecomment-992388709
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does rebasing the patches actually do anything? patches can be applied if the hunks have offsets.
> 
> For the future, I disagree: keeping patches up-to-date reduces the risk of them being unappliable in the future (if the differences around the change become too large).

Adding what I wrote on Matrix some time ago:
We should always (at least on major versions) rebase these patches to avoid running into issues with applying them on the next version.

The issue with patch files vs. a git repository is that the patch files have a limited set of context around each change. If that context isn't suffient anymore the patches fail to apply. My workflow for new systemd versions is typically:
 * checkout the old systemd version in a Git repostiry
 * git am all the patches
 * interactive rebase to new git tag
 * `git format-patch` and replace the files in the repo.
 * 
This has been going smooth so far.
