From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linuxManualConfig: revert #221707
Date: Fri, 28 Jul 2023 22:28:16 +0000
Message-ID: <245449.c1656399386@nixpkgs.nixlore.dev>
In-Reply-To: <245449@nixpkgs.nixlore.dev>
References: <245449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245449#issuecomment-1656399386
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I opened four PRs to reapply the easy changes.

The remaining are:

- 41f788b1217b05d8661ebb77bfc9d9f3f65b5dd2 "linuxManualConfig: use the default make target" which is a good idea but was implemented in a way that caused `buildDTBs` and `isModular` to be ineffective
- febe4776287fd81b9dc0fd88a8bcb686765c8a6b "linux: default stdenv.hostPlatform.linux-kernel" -- also probably a good idea but needs to be done very carefully
- f521f4613355f8628fe378dad4c41d3fd8886966 "linuxManualConfig: get rid of drvAttrs" -- the commit that moved a big chunk of code from one file to another; it's a good idea but we should wait until things settle down and we're sure nothing will need to be reverted before doing this.
- 7de3f08ce38aca9fddb5db7bcb7741fd389be9ef "linuxManualConfig: unpack directly into $dev", which I'm not sure ought to be reapplied
- d57568fcad7e3a9364850cb1c25d7a34693c02d5 "linuxManualConfig: install GDB scripts" -- this probably needs to be done differently if it is to be used without the previous commit.

It appears that a695425e46a89a879fbe290a4ffa162c2b4a20c9 isn't necessary; I think it was a partial revert of something that hasn't yet been unreverted post-this-PR.
