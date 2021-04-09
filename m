From: "drodriguez" <drodriguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix Darwin SDK module
Date: Fri, 09 Apr 2021 16:13:57 +0000
Message-ID: <118781.c816793478@nixpkgs.nixlore.dev>
In-Reply-To: <118781@nixpkgs.nixlore.dev>
References: <118781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118781#issuecomment-816793478
X-GitHub-Login: drodriguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If `fixCmakeFiles` doesn't work for CMake, then we can set `cmake.dontFixCmake = false` instead of adding hacks that are specific to building of only the `cmake`.

I think the problem is that `fixCmakeFiles` is a little bit of a shotgun approach. There's many references to `/usr` and `/opt` in the CMake files that you probably want to change. But there's others that are not that clear. Others are completely wrong. I think most of the usages of `dontFixCMake` had found one of those two latter groups, where it should not have been applied. A better approach would be having an actual patch, but it would be difficult to maintain, and with hundreds of instances of `/usr` and `/opt` there's always going to be false positives and false negatives. While I don't like doing things with a regular expression, I kinda understand the reason it was chosen.

You talk about setting `cmake.dontFixCmake = false`. From my reading of the code it doesn't seem to apply when one is building the `cmake` package, since it is only referenced inside `cmakeConfigurePhase`, which seems to be used when other derivations have `cmake` as a build dependency, but not for building `cmake` as a package itself (`cmakeConfigurePhase` is controlled by `dontUseCmakeConfigure`, which the `default.nix` sets to `false`). I did not want to modify anything about the flow of the package, because any change might affect many packages that depend on `cmake`.

In any case, I am quite noob and I don't fully know all the Nix capabilities: would it be possible to pass `cmake.dontFixCmake = false` when building the derivation, and would we be able to create a binary package out of that? If that's the case, I am willing to try modifying the flow slightly (moving the check for `dontFixCmake` inside `fixCmakeFiles` seems almost a non-functional change) and check the results, but I don't know if setting `dontFixCmake` externally is possible.
