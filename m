From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: need ping from inetutils on darwin
Date: Mon, 28 Nov 2022 01:06:21 +0000
Message-ID: <202277.c1328399476@nixpkgs.nixlore.dev>
In-Reply-To: <202277@nixpkgs.nixlore.dev>
References: <202277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202277#issuecomment-1328399476
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out `resholve` is not capable of handling `ping` (see abathur/resholve#29).

I strongly recommend using the fix that works for me: switching to use `netcat` on darwin. If the ping break affects anybody (the package already fails _silently_ at runtime; this is a strict improvement) they can raise an issue.

I'm extremely annoyed with the situaiton here, and I appreciate this is a) not your fault, and b) an inevitability of a complex distributed system, like maintaining nixpkgs, so I don't blame anybody (including the resholve maintainer) either. Please bear with me (or just skip the next paragraph).

Rant
I've spent more time than I would have liked trying to figure out resholve, and as someone new to it, I must say it is a _nightmare_. I had to spelunk multiple repositories to try to figure out what it was doing, (going three deep, through resholve, then to binlore, and then to yallback, only to land with what could perhaps have been recursive sql queries into a bundled sqlite database). In addition to intransigent code, the documentation itself admits it is not suitable; it's also not visible! I eventually found [nixpkgs/pkgs/development/misc/resholve at master · NixOS/nixpkgs](https://github.com/NixOS/nixpkgs/tree/c1c7bf5690ce65d375ee5465d5e0274c7d3176b1/pkgs/development/misc/resholve) and it doesn't help — the examples are less than useless (broken nix syntax). I see that resholve allows nix-naive packages to be integrated into nixpkgs, and we all benefit (I really like that it moves runtime failures to build time); however in its
current state, it is not fit for use.

While I'm not willing to spend any more time trying to figure out the resholve API, I am willing to help get this merged. So if you want me to persist with enabling ping, you (or someone else) will have to spend a while explaining it, to me.

Thanks for your time, and patience.
