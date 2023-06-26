From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 26 Jun 2023 18:35:36 +0000
Message-ID: <225513.c1608013604@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1608013604
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm

> I was not aware of this PR

... of course one has to take a look at PRs, discourse, issue. I advertised on all channels.

> ... FWIW I've seen `buildFHSUserEnv` solutions attempted in the past and they've never looked great. I think the concept is un-Nixy. There are also some different design goals; I didn't want to check in another big file like your `pkgs/development/julia-modules/default.nix` which inflates the Nixpkgs repo and has to be constantly updated.
> 

There are of course design trade-offs and I also pondered using a copy of the central registry and saw pros and cons in both approaches. In both cases you need a package database (it's just a format difference). In my case it's default.nix (generated programmatically), in your case it's a copy of the central register and both need regular updates. 

Here my thoughts back at my first draft: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1377743468

In addition, with a copy of the central registry you essentially block users picking up new versions and libraries until the nix community updates it. With nix providing a list of popular packages (my default.nix), you achieve caching them without blocking users to adopting new packages or versions.

In my opinion the Julia folks learned from others and with Pkg.jl being based on nix concepts the key strengths of nix (declarative environments and reproducibility) is solved directly in Julia.

> If anyone can provide examples of artifacts or packages that don't work with this PR's approach, I'd be happy to take a look. As far as I'm aware, the current PR provides good support for the Julia packages in the General registry.

I guess you saw examples.

Just to be clear, I really don't care which PR will get merged. What I care about is having a working and usable Julia experience on NixOS.
