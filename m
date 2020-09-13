From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 246 -> 246.4
Date: Sun, 13 Sep 2020 08:10:29 +0000
Message-ID: <97658.c691632660@nixpkgs.nixlore.dev>
In-Reply-To: <97658@nixpkgs.nixlore.dev>
References: <97658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97658#issuecomment-691632660
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bash-completion package test suite s very flakey and the test suite sometimes randomly takes hours on my machine. We should just completely disable the test suite on that package. It's a recurring issue and totally unrelated to this PR. I was wanting to make a pr for this for quite some time now but I keep forgetting.
> […](#)


I actually submitted a PR a while ago that should at least make it execute in parallel and thus massively speed up the execution. Was that reverted due to (the previously existing) flakiness?

Anyway, I've built the tested nixos set of this PR on my hydra instance and you can use it if you trust my binary cache. Most/all of the tests did finish and I just restarted a all the failed once again since there appeared to be some issue with one of the builders.
The result can be seen at https://hydra.h4ck.space/eval/1428 (ipv6 only).


Just pass the following to the `nix-build` invocation:
```
--option substituters "https://cache.nixos.org/ https://cache.h4ck.space/" --option trusted-public-keys "zeta:9zm3cHRlqz3T9HnRsodtQGGqHOLDAiB+8d0kOKnFI0M= cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" 
```
