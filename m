From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] netdata: 1.36.1 -> 1.37.1
Date: Fri, 23 Dec 2022 19:14:58 +0000
Message-ID: <207270.c1364257353@nixpkgs.nixlore.dev>
In-Reply-To: <207270@nixpkgs.nixlore.dev>
References: <207270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207270#issuecomment-1364257353
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, sadly they don't follow semantic versioning.
Do note that 1.36 deprecated that postgres module already.

So, a couple of options:
- do nothing, since most people will use autodetection and it will just work
- detect if the built configuration includes mentions of the old postgres module and refuse to build
- add a netdata137 attribute

For me, the second option is ideal, since netdata does not support 1.36 any longer.

The machinery to check it can then also be used to warn about deprecated modules.
