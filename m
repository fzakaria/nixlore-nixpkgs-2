From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babelfish: add meta.platforms
Date: Wed, 13 Jan 2021 15:30:14 +0000
Message-ID: <109178.c759524096@nixpkgs.nixlore.dev>
In-Reply-To: <109178@nixpkgs.nixlore.dev>
References: <109178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109178#issuecomment-759524096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel good either way given how few packages already have this, but have a weak preference for adding the explicit declaration in preparation for a more interesting merge strategy in the future.

Going by how many packages have something in nixpkgs is not an argument we can use except if we talk about backwards compatibility and how to move things on when doing tree wide changes. There are so many packages which are poorly maintained and only had treewide sed changes like unquote URLs in the last 5 years or so. Many of them use now anti patterns and if we base design decisions on how often something is done like this in nixpkgs on those packages we get really distorted stats.


Also I just thought about Go, Python and Rust packages again and if they are written in their pure languages without any c-bindings than they are most of the time Unix compatible except if they are specially designed for some operating system. If they have c-bindings or are only designed for a few platform then we should set platforms. For all other packages the compatibility depends more on the compiler or interpreter and setting platforms there only hurts non Linux platforms.

For example almost all python packages which only contain pure python code will work on Linux and Darwin and probably on all platforms 
that pythonn supports. It would just add a huge maintaince work if nix ever supported a new platform that is not unix and python also supported that. Then someone would need to change platforms for all all python packages they want to use just to discover in the end that all pure python packages just work.

Platforms right now (and broken) is mostly an information for hydra to not built packages which are known to not compile and to also inform users that the package they try to use definitely does not compile on their platform. It does not indicate that a package is properly tested on that platform. Seeing that I am one of the maybe 5 people which actively review packages on another platform than linux for me this just boils down to either a huge maintaince work (which I won't take) or actively putting non Linux platforms in a giant disadvantage.

In the current way of things we can't express that a package is known to be working well on a platform without restricting it on non tested platforms. There are proposed ways above to maybe change that but they are way out of scope of this PR.

@cole-h if this is really important to you I just merge this PR but I am actively thinking about removing platforms.unix from all go, python and rust packages to not have duplicated information in nixpkgs.
