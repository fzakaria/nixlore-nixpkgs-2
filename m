From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: start marking packages broken
Date: Sun, 29 May 2022 21:37:58 +0000
Message-ID: <173671.c1140529226@nixpkgs.nixlore.dev>
In-Reply-To: <173671@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671#issuecomment-1140529226
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For next time it would be really good if we built some more tooling around this. I kinda feel like flying blind at the moment.

Main thing I'm concerned about is the python-modules, since they can be broken for some python versions and not for others. The mark-broken script doesn't take that into account and I haven't checked every single one of them (more like cherry-picking 1 out of 50 or so).

I did most of:

- darwin
- aarch64-linux

TODO is x86_64-linux and maybe unmarking some packages broken which were fixed during ZHF. Also the checklist needs an update (but that's a lot of work...)

Notably missing are haskellPackages and linuxPackages, and some others that the mark-broken script cannot resolve easily.

I think it would be a good idea to merge this when it's mostly complete and then look at the eval to see what's left and maybe do that together.
