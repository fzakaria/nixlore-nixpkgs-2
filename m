From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: implement PEP 668
Date: Tue, 02 May 2023 13:45:29 +0000
Message-ID: <229166.c1531507376@nixpkgs.nixlore.dev>
In-Reply-To: <229166@nixpkgs.nixlore.dev>
References: <229166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229166#issuecomment-1531507376
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should nix profile install be mentioned here like in some other error messages?
> 
> Not while `nix profile` is still experimental
> 
> > Why isn't pip install --user mentioned in the error text?
> 
> `pip install --user` is also disabled by the PEP. I'm unsure why, but this is part of upstream's design. For some reason another tool called `pipx` is recommended for user installs on Debian.
> 
> > Thank you for looking into this. We should definitely have this file, however, I do not agree with the contents of the message.
> 
> +1 I wanted to show the capability and mostly took Debian's message and adapted it. The next step is to nail that message content down.
> 
> How about something like this:
> 
> > `pip install` doesn't work with Nix because Nix is a purely functional package manager with a unique approach to package and environment management. Nix manages packages and dependencies in an isolated manner to provide reproducible builds and environments, whereas `pip` is a package installer for Python that works with more traditional environments.
> > To use Python with Nix, have a look at the online documentation: https://nixos.org/manual/nixpkgs/stable/#python.

Sounds good to me! As @RaitoBezarius mentioned, it is indeed Python with/using Nixpkgs. I don't know how to exactly phrase it. I'd keep NixOS out of it here because it is also hard to express that succinct and making a change to this file is expensive. In the end users want to know how to go forward, and that is best described in the manual.
