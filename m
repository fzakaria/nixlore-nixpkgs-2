From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Json Query-All fails on MacOS
Date: Sun, 25 Oct 2020 11:48:02 +0000
Message-ID: <101094.c716134861@nixpkgs.nixlore.dev>
In-Reply-To: <101094@nixpkgs.nixlore.dev>
References: <101094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101094#issuecomment-716134861
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 
Okay that information helps me get a better understanding, I'm still quite confused.

> The information differs per platform

The package name/version/available-platforms/description is different on different platforms? I don't quite follow your trace example. If nix-env or the nix interpreter depends on a substitute trace package for darwin, can't I just point nix-env to the newest/fixed substitute package while it parses the packages available in the `-f` commit? 


> information isn't "stored"... you execute the *.nix files

Okay. What could a package possibly need to execute to tell me their package name, version, description, and available platforms? That should just be static information since it doesn't change with platform.

> generate JSON from the resulting *.drv files (essentially).

So the entire .drv has to be built just to get the package name? 


The relevant code seems to be somewhere here
https://github.com/NixOS/nix/blob/b0fbf3a6530c9421d9dc7fdef0c75e432c256980/src/nix-instantiate/nix-instantiate.cc#L80

Since it (image at the top of this issue) is printing out json package info for other packages, it appears it is inside of the [for loop](https://github.com/NixOS/nix/blob/b0fbf3a6530c9421d9dc7fdef0c75e432c256980/src/nix-instantiate/nix-instantiate.cc#L63), meaning (I think) that the DrvInfos were built successfully and somewhere when evaluating them (e.g. like `i.queryOutputName()` is where the error is being thrown). At least that's my best guess without setting up the entire environment and debugging the process directly.

Guidance as to relevant files/functions for this issue would be helpful. I'm comfortable with C++ , and as far as C++ codebases this does seem to be more well organized than most.
