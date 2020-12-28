From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] consul: rewrite nixos module
Date: Mon, 28 Dec 2020 20:36:12 +0000
Message-ID: <107798.c751856433@nixpkgs.nixlore.dev>
In-Reply-To: <107798@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798#issuecomment-751856433
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS tests fail, which is misleading:

The Github action https://github.com/NixOS/nixpkgs/pull/107798/checks?check_run_id=1617881367 says

> ## Success
> 
> Attempted: consul
>
> The following builds were skipped because they don't evaluate on x86_64-linux: consul.passthru.tests

So it says success when in fact it wasn't successful.

What can we do against that in general?

From https://logs.nix.ci/?key=nixos/nixpkgs.107798&attempt_id=2ae55234-6480-4039-a2ae-1214c7ec5326 the actual failure output is:

```
Cannot nix-instantiate `consul.passthru.tests' because:
...
The option `services.consul.extraConfig' does not exist.
```
