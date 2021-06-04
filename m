From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 13:38:46 +0000
Message-ID: <125418.c854731261@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#issuecomment-854731261
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i don't like the VLAN class as it is now: if you instantiate it, you have a struct full of non-initialized things that are all optional, and then you need to start it.

I think the actual question would be do we want to instantiate the handle (class) and run the process at the same time?

At the very least, we don't do that for machines.

Also, please note that the code between spinning up machines and spinning up vlans becomes a lot mor parallel: I _very highly_ value obvious code by virtue of parallel coding patterns.

Would you yield in this circumstance? (since it seems to be a trade-off decision)
