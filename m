From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: support adding additional compatibility packages
Date: Wed, 28 Jun 2023 19:56:13 +0000
Message-ID: <189398.c1612019240@nixpkgs.nixlore.dev>
In-Reply-To: <189398@nixpkgs.nixlore.dev>
References: <189398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189398#issuecomment-1612019240
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I quickly rebased the PR and moved the changelog to NixOS 23.11.

**However**:

Looking back at some of the code I wrote for this, I have to say that my implementation was *extremely* naive.

As you can see in the Valve docs, each compatibility tool should contain at least three things:
* The actual tool executable
* A `toolmanifest.vdf` file
* A `compatibilitytool.vdf` file

This is problematic. Let's take one of the only compability tools that I currently know to be packaged within `nixpkgs`: `SteamTinkerLaunch`. Let's look at that package on my system for a sec:

``` shell
$ tree /nix/store/78n73ynv5j3qkh2w9m7k42xyvm1ncgya-steamtinkerlaunch-12.12
78n73ynv5j3qkh2w9m7k42xyvm1ncgya-steamtinkerlaunch-12.12
├── bin
│   └── steamtinkerlaunch
└── share
    ├── applications
    │   └── steamtinkerlaunch.desktop
    ├── doc
    │   └── steamtinkerlaunch
    │       └── README.md
    ├── icons
    │   └── hicolor
    │       └── scalable
    │           └── apps
    │               └── steamtinkerlaunch.svg
    └── steamtinkerlaunch
    ... etc...
```

Using my naive solution, adding `programs.steam.extraCompatPackages = with pkgs; [ steamtinkerlaunch ]` would result in `STEAM_EXTRA_COMPAT_TOOLS_PATHS` containing `/nix/store/78n73ynv5j3qkh2w9m7k42xyvm1ncgya-steamtinkerlaunch-12.12/bin/`, which obviously dooes not contain the required `compatibilitytool.vdf` and `toolmanifest.vdf`, and as such Steam will not actually pick up this compatibility tools.

All of my previous tests were done with a quickly thrown together package derivation for `luxtorpeda` and `proton-ge` (both not included in `nixpkgs`) where all the output ended up being thrown into `$out/bin`. Not exactly great *ahem*

This presents two issues:
1. Packaging compatibility tools in a way that would cause them to be properly picked up by Steam clearly clashes with how package derivations are supposed to be written in Nix and nixpkgs. Throwing everything in `$out/bin` clearly isn't the correct solution.
2. Even if we had a proper way to package tools that would allow for them to be picked up by Steam, how would be actually enforce that all compatibility tools are packaged in this way in nixpkgs?

There might be SOME way around this, since I *believe* that Steam will also look in `/usr/share/steam/compatibilitytools.d` for compatibility tools. I don't know enough about Nix and NixOS to know this for sure, but if the required files are included in (e.g.) `$out/share/steam/compatibilitytools.d/steamtinkerlaunch` I *think* Nix(OS) will create the correct environment for Steam to pick these up?

I haven't had time to try this out yet, and it would still lead us back to issue (2.) of course.

Anyone else have any thoughts on this?
