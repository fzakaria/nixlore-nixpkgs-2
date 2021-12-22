From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: patch for uname to show the correct arch on arm macos
Date: Wed, 22 Dec 2021 09:26:12 +0000
Message-ID: <151484.c999421387@nixpkgs.nixlore.dev>
In-Reply-To: <151484@nixpkgs.nixlore.dev>
References: <151484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151484#issuecomment-999421387
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like nixpkgs coreutils is not rosetta aware like apple's uname, regardless of the patch, that's strange since I see `sysctl hw.cputype` does return two different values, so if coreutils calls that it should get the different values.
> 
> I don't understand why it changed from arm to x86 when we upgraded coreutils, but it doesn't seem related to this PR.

I think it would be undesireable for our coreutils uname to be rosetta aware though, as it would break compiling x86_64 stuff on aarch64-darwin natively using Rosetta in a lot of cases.
