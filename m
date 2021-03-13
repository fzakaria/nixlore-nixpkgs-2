From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 13 Mar 2021 12:19:27 +0000
Message-ID: <112477.c798274607@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-798274607
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Naming**
I would name it `mixRelease` as it is the same output you will get with `mix release`.
But something like `buildMixRelease` is also fine. Or `elixirMixRelease`.

I just won't keep the name `buildMix` as it is not the same output you will get with `mix build`.

**Old deprecated broken buildMix**
I'm a cruel person. If it is broken and nobody cares, why should we keep it?

**New mixBuild**
Just theoretical now. I followed the discussions.
If it would exist again I would assume it to do what `mix build` does.
But in my usecases not to package Elixir libraries but to use it whithin CI and archive excellent chaching (no rebuild if nothing changed).
In a perfect world no rebuild of dependency X if depenency did't changed.
But then again we are at the topic how to convert mix.lock dependencies to Nixpkg builds.

**Built releases not deployed on NixOS**
Of course this is a use case! But this will really shine, when we will archive to make Erlang cross compilation a polished thing (where DianaOlympus is working on).
