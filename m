From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 27 Jan 2021 14:50:12 +0000
Message-ID: <100655.c768336992@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-768336992
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the content of the host's ld.so.cache used at all?

Yes and no. There are two stages, see https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-767623231 for a longer description of them:

1. Outside the container, running capsule-capture-libs to figure out what graphics drivers we need to make available as "overrides" in the container
2. Inside the container, running the game (or steam-runtime-system-info or Proton or anything else you want to run in the container environment), using those "overrides" as a layer on top of the Steam Runtime

In the first stage, the host's ld.so.cache is used.

In the second stage, the host's ld.so.cache must not be used. We want to see the runtime's ld.so.cache.

> So, would it be bad if we hard-code another mostly non-existent path, but one that pressure-vessel could put something into?

No, that would not be bad - indeed I suspect you will find that it is necessary.

In the FHS bwrap environment where the first stage runs, you'd want to configure your bwrap to point it to a ld.so.cache that describes the FHS environment's libraries (your graphics drivers' dependencies). 

In the second stage, we would want to teach pressure-vessel to create a symlink, at that path inside the container, pointing to the Steam Runtime's `/etc/ld.so.cache`.

Further up this 127-comment saga, I think someone suggested that this could be called `/etc/ld-nix.so.cache`, but here's a hint for prototyping: if you prototype this by using the path `/var/cache/ldconfig/ld.so.cache` (borrowed from Clear Linux), then you will not need to patch pressure-vessel or libcapsule, because I already taught them about that path.

Now, I recognise that Nix developers in general don't want to use a path that is the same as any other distro uses, because if it did, Nix binaries would not be isolated from that distro's glibc. However, if *you* know that you, personally, are only going to run your prototype on NixOS and not on Clear Linux, then you can recycle Clear Linux's path to make prototyping easier - and then when all this works, you can search-and-replace it with a different path that is acceptable to Nix developers, and make the necessary 1-line change in pressure-vessel and libcapsule to teach them to use that path in addition to Clear Linux's.

If Nix people can agree on a suitable path (in `/etc`, `/var` or `/run` and chosen to avoid colliding with other files we might need, please), I'm happy to either receive the one-line patches for it, or write them myself. Those patches would consist of adding the chosen path to the static const arrays that already contain `/var/cache/ldconfig/ld.so.cache`: there's one in libcapsule and one in pressure-vessel.
