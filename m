From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: fetchZip: repack option to recompress the output
Date: Sun, 17 Sep 2023 14:06:02 +0000
Message-ID: <255657.c1722485518@nixpkgs.nixlore.dev>
In-Reply-To: <255657@nixpkgs.nixlore.dev>
References: <255657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255657#issuecomment-1722485518
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a rather common problem, yes.

Source Tor Browser builds (before they were removed from Nixpkgs) had basically the same issue.

If we are going to do this, then `fetchzip` is the proper place to do it, yes.

Though, realistically, I think it needs to be `repack = true`, not `dontUnpack = true`, because `git archive` that GitHub and GitLab produce their downloads with is not deterministic (which is why `fetchzip` exists in the first place).

So, something like

- unpack to `/build`,
- `tar --create --file /nix/store/hash-output.tar.xz --xz --sort=name --mode='a+rw' --mtime='1970-01-01' source`,
- ???
- profit.
