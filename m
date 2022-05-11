From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyctl: add installCheckPhase to test binary successfully runs after build
Date: Wed, 11 May 2022 03:01:58 +0000
Message-ID: <172428.c1123128362@nixpkgs.nixlore.dev>
In-Reply-To: <172428@nixpkgs.nixlore.dev>
References: <172428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172428#issuecomment-1123128362
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, i was looking into this too:

```
[nix-shell:~/.cache/nixpkgs-review/pr-172428-1]$ nix-build nixpkgs/ -A flyctl.tests
this derivation will be built:
  /nix/store/0qxn9fqpb1755idvwb3y3q862wyrv6z0-flyctl-0.0.323-test-version.drv
building '/nix/store/0qxn9fqpb1755idvwb3y3q862wyrv6z0-flyctl-0.0.323-test-version.drv'...
Error accessing config directory at $HOME/.fly mkdir /homeless-shelter: permission denied
Error failed creating config directory: mkdir /homeless-shelter: permission denied
error: builder for '/nix/store/0qxn9fqpb1755idvwb3y3q862wyrv6z0-flyctl-0.0.323-test-version.drv' failed with exit code 1;
```

I don't know how to fix it right now.

I also found setting HOME to temp dir...

https://github.com/NixOS/nixpkgs/issues/16144#issuecomment-225422439
https://githubmemory.com/repo/svanderburg/node2nix/issues/217

`export HOME=$(mktemp -d)`

There seem to be no prePhase.

Any idea how to fix this @Artturin?
