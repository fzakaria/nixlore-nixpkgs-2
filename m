From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] convos: 5.00 -> 5.11
Date: Wed, 20 Jan 2021 08:50:28 +0000
Message-ID: <110054.c763440049@nixpkgs.nixlore.dev>
In-Reply-To: <110054@nixpkgs.nixlore.dev>
References: <110054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110054#issuecomment-763440049
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 110054` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 47 packages failed to build and are new build failures:

The checkPhase for Mojolicious seems to cause the problem - from https://termbin.com/mf6s:
```
t/mojo/daemon.t ............................ 1/? 
#   Failed test 'No tests run for subtest "Minimal application"'
#   at t/mojo/daemon.t line 35.
Can't create listen socket: Operation not permitted at /private/tmp/nix-build-perl5.30.3-Mojolicious-8.71.drv-0/Mojolicious-8.71/blib/lib/Mojo/IOLoop.pm line 130.
# Tests were run but no plan was declared and done_testing() was not seen.
# Looks like your test exited with 255 just after 1.
```

I'm able to reproduce this problem on my darwin x64 running macOS 10.15.7 under `nixpkgs-review`, however `nix-build -A convos` and `nix-build -A perlPackages.Mojolicious` works fine. Some sandboxing on darwin seems to cause problems binding to localhost I think.
