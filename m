From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Fri, 22 Jan 2021 17:49:48 +0000
Message-ID: <100655.c765581863@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-765581863
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add $ORIGIN to the RUNPATH of the libraries bundled with pressure-vessel. @smcv, would there be a problem with that?

No, we can't really add RUNPATHs to those bundled libraries. They're taken from Steam Runtime 1 'scout', without modification, and need to be suitable for use as part of the normal scout runtime, and also suitable for use in pressure-vessel. We don't want to rebuild every library every time, because doing a Steam Runtime release is quite slow enough already, *without* doing that! We only want to recompile big libraries like GLib when we have actually changed them. Editing precompiled libraries in-place is not something we want to be getting into either, because we want the build process to be as boring and predictable as possible.

However, it shouldn't be necessary to add RPATHs or RUNPATHs to them, because the RPATH in the binaries is enough to get our bundled libraries used if there's no other copy available, and they're so ancient that if a system copy does get into the search path, it ought to be an equally acceptable substitute.

That reasoning doesn't really apply if you build your own binary copy of all of pressure-vessel against a newer version of GLib, but that's not really something we are ever going to be able to support. Official builds of pressure-vessel are done in a Steam Runtime 1 'scout' container (actually a chroot, on an Open Build Service instance) so that they will only require these relatively ancient libraries. The [official Docker container](https://gitlab.steamos.cloud/steamrt/scout/sdk) should be suitable too: that's what the CI uses. What I actually use at the moment for my own development/testing cycle is an ad-hoc build environment using `bwrap` and an unpacked SDK tarball, but I should probably switch to Podman or something.

Sorry, we don't currently have a user-friendly guide to building your own patched pressure-vessel: there aren't really enough of us working on it to have the resources for nice-to-haves like that.

> I tried getting the old glib pressure-vessel links against, but for some reason it doesn't build

We're using [a distro-patched version of GLib](https://repo.steampowered.com/steamrt/pool/main/g/glib2.0/), originally from Ubuntu 12.04, with further changes (including some backported fixes), and we're building it in the Steam Runtime 1 'scout' environment, so the compiler/dependencies/etc. are all similarly old. I wouldn't be surprised if it fails to build with a more modern toolchain or more modern dependencies.

> This issue should not be present if pressure-vessel is built in the depot, but I'd like more people to test it before we get to that

After I've done some preliminary review to check that your branch looks reasonable, I can get the steamos.cloud build system to prepare a more portable build for you, but that'll have to wait until I have enough time available.
