From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: disable line-clearing with TERM=dumb
Date: Fri, 01 Jul 2022 19:02:16 +0000
Message-ID: <179027.c1172636240@nixpkgs.nixlore.dev>
In-Reply-To: <179027@nixpkgs.nixlore.dev>
References: <179027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179027#issuecomment-1172636240
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why?

because carrying nix-specific patches to a build system just to make output a little prettier has a pretty bad cost/benefit ratio. this looks benign, but as soon as someone depends ninja doing what it does we'd have to patch that as well. (unlikely, but possible!)

> says term

fd 0 is `/dev/null` though, so `[ -t 0 ]` says pipe as well. `tty` checks fd 0 to determine whether something is running on a tty or not as well, which is where our initial assertion came from. ninja checks fd 1 as you noted, a case could be made that it should check 0 instead?

in any case though: patching ninja for slight cosmetic changes is not the solution. we'd be better off patching nix to occasionally flush a line to the log reader once a certain buffer size limit is exceeded.
