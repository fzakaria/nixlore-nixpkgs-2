From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: fix static building on aarch64
Date: Tue, 14 Jun 2022 19:29:24 +0000
Message-ID: <174266.c1155630474@nixpkgs.nixlore.dev>
In-Reply-To: <174266@nixpkgs.nixlore.dev>
References: <174266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174266#issuecomment-1155630474
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well at least the dtc makefile builds both .so and .a for libfdt regardless whether building static or not.

Yeah, that's often the case — static-only build environments are pretty rare (although not unique to Nix), so patching to make them work static-only is something we have to do fairly often.  For example, a little while ago I had a similar problem with selinux, resulting in [this patch](https://lore.kernel.org/selinux/20211113141616.361640-1-hi@alyssa.is/).

> Well, if it had not worked for me, there wouldn't be a PR.
> But I have not tested it since I made the PR, I will retest.

Just to make sure we're on the same page, here's what I'm trying (on aarch64 Linux):

```
nix-build https://github.com/NixOS/nixpkgs/tarball/pull/174266/head -A pkgsStatic.dtc
```
