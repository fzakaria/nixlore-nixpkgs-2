From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: unstable-2022-07-24 -> unstable-2022-07-29, refactor
Date: Mon, 22 Aug 2022 14:19:06 +0000
Message-ID: <185866.c1222428769@nixpkgs.nixlore.dev>
In-Reply-To: <185866@nixpkgs.nixlore.dev>
References: <185866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185866#issuecomment-1222428769
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I think `nix develop` command's behavior should be discussed at NixOS/Nix repostiory and what we should talk about is how to deal with it (or do nothing) as a package of the Nix/nixpkgs ecosystem.

Yes! I felt we wouldn't need to work around it at our side if it would be fixed at the nix side. The original patch to the upstream https://github.com/NixOS/nix/pull/6800 wasn't really rejected, but somehow the OP has withdrawn it saying that it is a *warning* message rather than an *error*. I personally don't see any immediate obstacles in applying the change of https://github.com/NixOS/nix/pull/6800, so I initially guessed that it would be rather easy to be accepted. If there is really a rationale for `nix develop` to hack `EPOCHREALTIME`, I would rather want to see a workaround at the ble.sh side after identifying the actual rationale.

> The problem is that regardless of whether the behavior of the `nix develop` command is changed or not, the current `nix develop` command gives a warning when it's used with `ble.sh`. And the users can be confused as to why the warning is given in the first place and it could make users to spend all day debugging. (as I did.)

If the patch to the upstream would be blocked for some reason, I can agree to apply a tentative workaround in the blesh package. If that's the case, I also agree with the following suggestion:

> My idea is that it would be more user-friendly to just silence the warning by patching and remove the readonly. Because I assume it's highly uncommon to unset `EPOCHREALTIME` in the first place, as you say. So almost no one gonna unset `EPOCHREALTIME` I guess. And adding a notice like `do not unset EPOCHREALTIME. it will break ble.sh` in README or somewhere else for Nix users would be a compromise for the readonly role. (NOTE: I'm only talking about the nixpkgs's `ble.sh` here, the original `ble.sh` itself should keep the readonly flag.)

----

> (A little side-note: Since Bash does not have readonly on it by default, it's possible to unset it in plain Bash even if it's not a good idea. So actually we really need to think carefully about what `nix develop` should behave since `nix develop` is not a opinionated command I think.)

Maybe I miss the point, but that seems somewhat the opposite to me. When we regard `nix develop` as an environment and ble.sh as an application working therein, as far as `nix develop` claims to be unopinionated or transparent, shouldn't `nix develop` also allow an application to make `EPOCHREALTIME` readonly as is allowed in the plain Bash? When we regard them the other way around (i.e., ble.sh/nix-develop as an environment/application, respectively), ble.sh is admittedly *opinionated* in this aspect but that doesn't seem to conflict with `nix develop` being an *unopinionated* command; These are separate projects after all.

----

> The only thing I worry about is the availability of the tarball. Are you sure that the tarball for `https://github.com/akinomyoga/ble.sh/releases/download/nightly/ble-nightly-20220729+a22e145.tar.xz` is available after a new nightly version is released?

I assure you that. There was a discussion within the PR of nightly builds https://github.com/akinomyoga/ble.sh/pull/197#discussion_r895232083, where I pushed to preserve all the past tarballs.

----

I think someone needs to take a step to recreate https://github.com/NixOS/nix/pull/6800, but unfortunately, I don't have sufficient knowledge on Nix to build and test Nix and/or `nix develop` that I modified. Or we may just ask @ryanong if it would be possible to reopen and proceed with the PR.
