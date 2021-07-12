From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebar3 not bulding on mac M1 due to failed checks
Date: Mon, 12 Jul 2021 13:22:56 +0000
Message-ID: <130012.c878275777@nixpkgs.nixlore.dev>
In-Reply-To: <130012@nixpkgs.nixlore.dev>
References: <130012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130012#issuecomment-878275777
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada thanks for the quick response!

I can understand the resource constraints issue, but doesn't that mean we can't be sure that anything other than the current OTP version works?

I actually tried just disabling the checks, but neither trying to install `beam.packages.erlangR23.rebar3.overrideAttrs (old: { doCheck = false; })`, nor trying to make an overlay like:
```nix
(final: prev: { beam = (prev.beam // { packages = (prev.beam.packages // { erlangR23 = (prev.beam.packages.erlangR23 // { rebar3 = (prev.beam.packages.erlangR23.rebar3.overrideAttrs (old: { doCheck = false; })); }); }); }); })
```
seemed to work (I also tried overriding the `checkPhase` with an empty script, also to no effect). I'm certainly not a nix pro, so I might've done something incorrectly – I remember QT requiring some scoped package shenanigans, maybe Erlang-based packages also need some specific way of overriding I'm not aware of? I'm also not sure what other attributes you could mean with:

> overriding some of the test phase attributes

I could try and see what makes it work on M1 if I get some pointers.

As for satisfying your curiosity – yeah, I'm trying to see if nix could be a useful tool for providing reproducible dev environments where I work. As far as I know, migrating from 23 -> 24 on applications that are behind is not on the radar. Probably not that surprising given one of them has almost 600k lines of actual Elixir code. Not being able to easily pin a certain version of a language/tool is kind of unfortunate if you are trying to bolt nix onto some project (and not Erlang-specific either, I have the same issue with Ruby suddenly bumping from 2.7.3 to 2.7.4).
