From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Fri, 10 Dec 2021 14:09:03 +0000
Message-ID: <124556.c991003700@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-991003700
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think @tfc ?

So from my perspective there are multiple use cases for this wrapper:

- have *working* wrappers on macos
- have static unscripted wrappers on linux
- have wrappers that are *faster* than bash based wrappers

having sanitizers in the binaries by default provides *working* wrappers (apart from the fact that we need to figure out that one problem on macos with the sanitizers) with a secure default. i think having sanitizers in the tests is not enough because we might have a rest chance to end up with some kind of strange makewrapper flags that lead to an unsafe binary that is not covered by the tests. it's a risk to that then have do strange things instead of loudly exploding.

for the case of "i want fast wrappers" you can simply build a system with the secure ones, see that it works and then rebuild without sanitizers. disabling this security option should most likely be a conscious choice.
