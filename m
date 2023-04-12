From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crosscompilation docs confusing / Ideas for LLVM stdenv
Date: Wed, 12 Apr 2023 22:06:54 +0000
Message-ID: <225074.c1506022489@nixpkgs.nixlore.dev>
In-Reply-To: <225074@nixpkgs.nixlore.dev>
References: <225074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225074#issuecomment-1506022489
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rrbutani Thanks for your extensive answer! This cleared things up a lot for me. I also went over various Autotools-related docs on the topic and I now think I understand the difference. Regarding when rebuilds are triggered, I'm testing this ATM.

My actual use case is building RBE images *with* nix. At the moment the build caches of `rules_ll` invocations arent reproducible across machines. Roughly speaking my use case is building Bazel itself with Clang/LLVM and then creating a Container that contains that Bazel and a Clang/LLVM C++ toolchain so that we can use that as remote execution Docker image.

I'm close to getting it to work in a way that the Bazel remote execution toolchain 1:1 maps to a local nix dev environment. I believe that this actually makes it possible to build e.g. a cache up with CI and then pull artifacts from that cache for reuse with *local, non-remote* builds. Or with trusted parties, users could share caches across machines without the need for remote execution runners at all. Or something in between 😃

Almost works. Almost 😅 I'll let you know when this actually works and/or I have some code ready.

This is why I keep running into these complicated issues lol.
