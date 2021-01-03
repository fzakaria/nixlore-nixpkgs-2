From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 03 Jan 2021 12:11:38 +0000
Message-ID: <100655.c753607790@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-753607790
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see https://github.com/ValveSoftware/steam-runtime/tree/master/doc and in particular https://github.com/ValveSoftware/steam-runtime/blob/master/doc/goals.md before proposing new approaches to runtimes. I appreciate the effort people are putting in here, but we have already thought about this quite a lot, and time that I spend responding to "why can't you just..." is time that I am not spending on making it work better (on NixOS or elsewhere), which doesn't help anyone.

> wouldn't you want the libraries for soldier to include RUNPATH ${ORIGIN}, so that they prefer the co-located curated libraries?

tl;dr: No, indiscriminately loading every library from the runtime would break graphics drivers. We tried something equivalent to that [in 2013](https://github.com/ValveSoftware/steam-runtime/blob/master/doc/possible-designs.md#2013-ld_library_path-scout-runtime).

We have to take the graphics drivers from the host system (or maybe a recent Flatpak runtime), because your GPU might require a recent version of Mesa, and we are planning for a future in which soldier continues to be supported for many years. We can't just take the version of Mesa from soldier, because your GPU might be too new for it; we also can't just backport the latest Mesa into soldier, because eventually it will no longer be feasible to do that backport (it will need newer supporting libraries and LLVM). Or, if you're using proprietary drivers such as NVIDIA's, we have to use the version of the user-space driver that matches the kernel-side driver, because they are not designed to be cross-compatible between versions.

Then, for each shared library `libfoo` in the recursive dependencies of your graphics drivers (most obviously `libc`, `libgcc` and `libdrm`), we have to be able to choose to use the version of `libfoo` from the same place as the graphics driver, *or* from the runtime, whichever one is newer. We cannot just use the version of `libfoo` from the same place as the graphics driver unconditionally, because if we did, and it was older than the one in the runtime, we would be breaking the dependencies of libraries in the runtime. We also can't use the `libfoo` from the runtime unconditionally, because if we did, and it was older than the one next to the graphics driver, we would be breaking the dependencies of the graphics driver.

(We also don't want to be compiling the entire runtime from first principles: we need to pick up security updates for "most" runtime libraries directly from Debian, without having to curate the whole thing ourselves for however many years it's in use. I think people might be overestimating how large the Steam Runtime development team is and how much time is available to put into each runtime or each distribution.)

> I would much rather package the various scout, soldier, sniper, medic, pyro, ... runtimes and tell steam where to find it

Sorry, this is not going to happen. Valve are not going to go for a setup in which deployment of a Steam Runtime update or a new branch of the Steam Runtime gets stalled by waiting for NixOS to package it (or waiting for Debian to package it, or waiting for Arch to package it, or any other distribution - NixOS is not special here). They need to be able to deploy an updated package into the SteamLinuxRuntime_soldier depot in the Steampipe CDN, and count on it actually being used to run games by the time the next Proton update goes out.

I hope you can see why Valve would not be happy about the support burden of "NixOS is using their own different builds and won't pick up updates until a NixOS maintainer notices that a change has occurred". There are too many distributions for it to be feasible to special-case them all: the point of the Steam Runtime is to *reduce* the differences. If we give NixOS special treatment, then every other distribution with an unusual setup will also want special treatment, and that just can't scale.

> I guess my ask is, allow some way for users to prevent binaries being pulled down at runtime.

This is the opposite of how Steam works. The Steampipe CDN is all about making sure that you're running the current binaries for each game and each compat tool (historically Proton, and now the soldier runtime as well), so that nobody needs to keep trying to support older binaries for the games and the compat tools.
