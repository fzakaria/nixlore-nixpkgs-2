From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lv2: reduce closure
Date: Tue, 15 Feb 2022 01:56:00 +0000
Message-ID: <159875.rc806384316@nixpkgs.nixlore.dev>
In-Reply-To: <159875.rc806197771@nixpkgs.nixlore.dev>
References: <159875@nixpkgs.nixlore.dev> <159875.rc806197771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159875#discussion_r806384316
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/lv2/default.nix b/pkgs/development/libraries/audio/lv2/default.nix
> @@ -1,18 +1,32 @@
> -{ lib, stdenv, fetchurl, gtk2, libsndfile, pkg-config, python3, wafHook }:

I think at this point it is preferable to drop `gtk2`. If someone uses the `scope` example plug-in for tests like [Carla](https://github.com/falkTX/Carla/blob/b8d38e395c215eed189a4849972f90af810ef971/source/tests.old/CarlaUtils2.cpp#L88) did, they can easily replace it with another plug-in. If they really want to use that plug-in, they can build a separate derivation. I would not expect anyone to actually need that and getting rid (or at least getting closer to getting rid) of GTK 2 on the ISO would be nice.
