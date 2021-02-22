From: "debarshiray" <debarshiray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Mon, 22 Feb 2021 17:43:54 +0000
Message-ID: <110473.c783549471@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#issuecomment-783549471
X-GitHub-Login: debarshiray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if you're familiar with nix,

No, I wasn't aware of the inner workings of Nix. So, thanks for the explanation!

I should probably set up a NixOS VM to play with.

> it's a little strange in
> that when we compile toolbox, the toolbox binary has a hardcoded
> path to glibc which points to a non-fhs compliant location
> (under /nix/store/hash-unique-to-version-glibc), which is also where
> toolbox is located (at /nix/store/hash-unique-to-version-toolbox). To
> allow the toolbox binary to run, I have to bind-mount both of these
> volumes upon creation of a new toolbox

Normally, on a NixOS host, how does the `toolbox(1)` binary work? Is `/nix/store/hash-unique-to-version-toolbox)` bind mounted as `/usr/bin/toolbox`? What about glibc's shared object?

> the path to the toolbox binary
> is handled automatically, but the glibc path which I do so with an
> in-tree nixpkgs specific patch

What do you mean by *the toolbox binary is handled automatically*?

> Solving this issue and upstreaming containers/toolbox#675 are
> the only two roadblocks to merging this (I believe) since you fixed
> and merged my other upstream pr.

Barring details, I think I agree with the overall direction of that PR. I am busy with some non-Toolbox things right now. I will get to it as soon as I can switch back.
