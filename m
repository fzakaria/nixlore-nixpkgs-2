From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Fri, 28 Oct 2022 13:05:18 +0000
Message-ID: <197547.c1294976784@nixpkgs.nixlore.dev>
In-Reply-To: <197547@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#issuecomment-1294976784
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is non-compositional

I'm not sure I follow. You may be referring to either commit.
 - If you refer to the introduction and checking of `class`: The purpose of nominal typing is to prevent bad compositions without having to both the user with irrelevant details.
 - If you refer to the treatment of flake attrsets in the module system: I've already proposed an alternative that did not couple with flakes, but that was shot down because allowing arbitrary manipulation of all modules would allow the possibility of behaviors that make modules harder to understand.

> bloats the evalModules arguments

I disagree. It is optional and it will only be set in contexts where `imports` are expected to be used. For example, NixOS sets it only once per system, counting specialisations as systems of course. Submodules that provide the various `foo.<name>.{x,y,z}` don't need to set it.

`class` does have some use as a special arg, as it allows conditionals in modules that are otherwise identical between, say, `nixos` and `darwin`.

> there is a much simpler solution [#196584 (comment)](https://github.com/NixOS/nixpkgs/issues/196584#issuecomment-1282602545)

That's unnecessary logic. I'd rather read some extra attribute paths than some custom `map` call that doesn't transfer between classes.
