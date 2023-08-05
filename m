From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: accept build and host arguments
Date: Sat, 05 Aug 2023 06:19:07 +0000
Message-ID: <246690.c1666408340@nixpkgs.nixlore.dev>
In-Reply-To: <246690@nixpkgs.nixlore.dev>
References: <246690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246690#issuecomment-1666408340
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nowadays the platforms are configured automatically in `hardware-configuration.nix`,

That's fine if you've already installed your system, but how are you supposed to specify a cross-compilation target *when building the installer*?

It seems like your first [review comment](https://github.com/NixOS/nixpkgs/pull/246690#pullrequestreview-1560011489) was written without noticing this.

Your [second comment](https://github.com/NixOS/nixpkgs/pull/246690#issuecomment-1663163719) appears to have been written after realizing that this is all about building the installer.

@samueldr [objected to](https://github.com/NixOS/nixpkgs/pull/194153#discussion_r1278207221) passing these values as module parameters.  It seems that you are insisting that I do so.  I don't care which approach, but it looks like the two of you disagree about this.

> To achieve your goal of making images more accessible

My goal is to be able to pass a `buildPlatform` and `hostPlatform` to `nixpkgs` when building a NixOS installer.

> * Improve documentation; make it more file based

That's nice, but not really relevant to my goal here.

> * Write a scaffolding tool for image configurations.

That is quite an unreasonable demand.  Launch an entire project simply to pass two arguments to `nixpkgs`?  Be serious.
