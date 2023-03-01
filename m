From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Wed, 01 Mar 2023 22:43:48 +0000
Message-ID: <218265.c1450965598@nixpkgs.nixlore.dev>
In-Reply-To: <218265@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#issuecomment-1450965598
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I overrode icu and it's built! Here are the logs: https://gist.github.com/SomeoneSerge/f2c97760bbfe3f2c6ff2d15cd6a0cb8b

Woohoo, that's fantastic! So I guess we should be overriding `stdenv` for cpp build dependencies? why just icu and not the other deps as well?

> I can see a very strange warning there that looks like it should've been an error xD: 2023-03-01 14:37:06.969741: W tensorflow/compiler/xla/stream_executor/platform/default/dso_loader.cc:64] Could not load dynamic library 'libcudart.so.11.0'; dlerror: libcudart.so.11.0: cannot open shared object file: No such file or directory

hmm yeah that looks sus. maybe something to do with nvidia drivers not being available inside the nix build environment?

> I suspect that overriding buildPythonPackage's stdenv was irrelevant after all. OTOH, it's more consistent that as many tf's dependencies as possible use the same toolchain, I suggest (totally not because I'm lazy) we just merge it this way and see how we survive the next gcc major release

hehe this sounds logical to me... totally not bc I'm enabling laziness 👀. but it would be good to have as much as possible on a single toolchain

> If someone tells me it's ok to merge it as it is now, I'll just rebase --autosquash and let it go

I think this sounds good to me. I haven't reviewed the diff in detail, but happy to take a look once you feel that it's ready!
