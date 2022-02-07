From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: fix linux url and updater
Date: Mon, 07 Feb 2022 17:11:06 +0000
Message-ID: <158477.c1031708717@nixpkgs.nixlore.dev>
In-Reply-To: <158477@nixpkgs.nixlore.dev>
References: <158477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158477#issuecomment-1031708717
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/158477/head:refs/nixpkgs-review/1
remote: Enumerating objects: 443, done.
remote: Counting objects: 100% (288/288), done.
remote: Compressing objects: 100% (34/34), done.
remote: Total 443 (delta 263), reused 263 (delta 254), pack-reused 155
Receiving objects: 100% (443/443), 1.22 MiB | 1.48 MiB/s, done.
Resolving deltas: 100% (305/305), completed with 117 local objects.
From https://github.com/NixOS/nixpkgs
   ee0e8cac4e2..21e7625d685  master                -> refs/nixpkgs-review/0
 + 81f99f4170b...87ef1e84fd0 refs/pull/158477/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/siraben/.cache/nixpkgs-review/pr-158477/nixpkgs 21e7625d6854a95d1ecb4e463a7f1e52513ad7b4
Preparing worktree (detached HEAD 21e7625d685)
Updating files: 100% (29458/29458), done.
HEAD is now at 21e7625d685 bloomrpc: init at 1.5.3 (#120292)
$ nix-env --option system aarch64-darwin -f /Users/siraben/.cache/nixpkgs-review/pr-158477/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 87ef1e84fd0b75a6e1c7dcab0fed06cb08d6f34c
Automatic merge went well; stopped before committing as requested
$ nix-env --option system aarch64-darwin -f /Users/siraben/.cache/nixpkgs-review/pr-158477/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
slack (4.22.0 → 4.23.0)

$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/siraben/.cache/nixpkgs-review/pr-158477/build.nix
error: builder for '/nix/store/6q7kym165d9wbv7gr8d3ivahyhsbbma9-Slack-4.23.0-macOS.dmg.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://downloads.slack-edge.com/releases/macos/4.23.0/prod/arm64/Slack-4.23.0-macOS.dmg
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >  26 84.3M   26 22.0M    0     0   280k      0  0:05:08  0:01:20  0:03:48     0
       > curl: (56) OpenSSL SSL_read: Connection reset by peer, errno 54
       > error: cannot download Slack-4.23.0-macOS.dmg from any mirror
       For full logs, run 'nix log /nix/store/6q7kym165d9wbv7gr8d3ivahyhsbbma9-Slack-4.23.0-macOS.dmg.drv'.
error: 1 dependencies of derivation '/nix/store/pfy9grsjyklwfj9106rksmxli7n4mmrb-slack-4.23.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ww264b1v1pjfvh1aarc8r0d8wml00f2v-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/158477

1 package failed to build:
slack

error: build log of '/nix/store/pfy9grsjyklwfj9106rksmxli7n4mmrb-slack-4.23.0.drv' is not available
error: build log of '/nix/store/6xqala872n5fz3qxjzz47rdrwgk2006x-slack-4.23.0' is not available
Posting result comment on https://github.com/NixOS/nixpkgs/pull/158477
$ nix-shell /Users/siraben/.cache/nixpkgs-review/pr-158477/shell.nix
```
