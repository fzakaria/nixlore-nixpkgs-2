From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/cc-wrapper: add libstdc++fs into default library path for clang
Date: Fri, 27 Jan 2023 22:26:49 +0000
Message-ID: <213021.c1407138682@nixpkgs.nixlore.dev>
In-Reply-To: <213021@nixpkgs.nixlore.dev>
References: <213021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213021#issuecomment-1407138682
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

15k rebuilds, more than I expected, but maybe ~ok for `staging-next`?

```
$ ./maintainers/scripts/rebuild-amount.sh HEAD^
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
      1 pkgs-lib-tests
      1 x86_64-darwin
  15523 x86_64-linux
```

I expected only affect the only packages that use `clangStdenv` in one form or another. But maybe it's something like `mesa`?
