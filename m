From: "ScottFreeCode" <ScottFreeCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Neutralino
Date: Fri, 16 Sep 2022 11:58:14 +0000
Message-ID: <190686.c1249275811@nixpkgs.nixlore.dev>
In-Reply-To: <190686@nixpkgs.nixlore.dev>
References: <190686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190686#issuecomment-1249275811
X-GitHub-Login: ScottFreeCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not necessarily volunteering to maintain this yet (we'll have to see which system proves most useful for me), but I think I can package this once I figure out which Nix packages contain its dependencies. The libraries are listed very nicely in the build configuration JSON (as are some compiler flags that may or may not be needed), it's just a matter of finding their Nix names.

There are two ways it could be done: patch the official prebuilt binary (which are what's used by the commandline helper tool) or build from source (which looks easy judging from the JSON configuration).

_If_ I'm reading the system right, we would need a patched version in order to:

- run dev mode on NixOS
- build a bundled app to run on NixOS

(It also might be possible to apply the same patching we could do to the prebuilt binary, to bundled Neutralino apps out there. I'll have to find a good example or I can make one by using the bundler to bundle a non-NixOS instance of a hello-world app.)

It _looks_ as though the bundler in the NPM commandline helper would use the prebuilt binaries, accomplishing the bundling equivalent of cross-compilation, and this being a Node package it might just run as-is even on NixOS (I have confirmed it is able to do so for commands that download the prebuilts and that attempt to run dev mode, which fails on the binary load due to the linker). In other words, I think it might be possible to run the bundler on NixOS and get packages that work for other OSes, without even patching anything. _I have not tested this yet._
