From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: Packaging the Flutter engine
Date: Tue, 29 Nov 2022 08:03:25 +0000
Message-ID: <201574.c1330231936@nixpkgs.nixlore.dev>
In-Reply-To: <201574@nixpkgs.nixlore.dev>
References: <201574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201574#issuecomment-1330231936
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Flutter SDK fetches many executable components from Google's servers at runtime.

thats bad, but does not justify a source build.
we can prefetch all these binaries on build time

> By building the Flutter SDK manually, we can make sure everything is linked to Nix store libraries

gclient spends ONE HOUR just to fetch all the sources ...
so ideally, you will do a split build (one nix derivation per node in the build graph)
maybe overriding some packages with cached versions from nixpkgs (to save build time)

i collected some links in https://nixos.wiki/wiki/Gn

im not saying that source build is a bad idea
im just warning you that it could be a lot of work (developer time + cpu time)
