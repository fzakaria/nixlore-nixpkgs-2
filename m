From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 11 May 2024 01:16:52 +0000
Message-ID: <143820.r2050973030@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#pullrequestreview-2050973030
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done a little bit of picking through this, and although I am not particularly convinced the impurity is the level of a problem suggested by others, I am not sure that the FUSE based approach supports future use cases, or has very fair semantics (unless I misunderstand).

I am also not sure what the comment means re: unix sockets and buffering and not being able to detect poll(): FUSE is in a sense turning the filesystem into a socket, with *some* kernel advantages, but it seems to me like it's plausibly about the same number of round trips to have a Unix socket ~~datagram~~stream mode protocol that looks like:

-> request token of type TYPE
<- grant token of type TYPE
-> give back token of type TYPE

in arbitrary order. Then if the socket gets closed you assume the client died. This seems basically equivalent to the FUSE implementation with fewer crimes, *assuming you control the clients*.

That said, I *do* see the need to have cursed FUSE things *somewhere* to be able to implement bridging into the make clients and have it actually work properly with some more sensible protocol, and it is probably better for the cursed FUSE things to *not* be inside the builder :(

I guess it's really just, it is kind of sad, because the actual protocol is the problem causing us suffering here, but it's in software we don't control unless we like, patch make and ninja.
