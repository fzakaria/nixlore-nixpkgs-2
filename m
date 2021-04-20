From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC fixing build-mix
Date: Tue, 20 Apr 2021 07:08:44 +0000
Message-ID: <105002.c823031587@nixpkgs.nixlore.dev>
In-Reply-To: <105002@nixpkgs.nixlore.dev>
References: <105002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105002#issuecomment-823031587
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the current fetchmixdeps fetches dependencies from the internet. Building in this way makes it nowhere apparent that the derivation has dependencies on the internet

I think it's pretty clear it depends on the internet, but mix has more logic. What happened for example when the version of mix run in the FOD changes the output format? We wouldn't notice for a long time, because if a build result for the specified output hash is cached, it will not attempt to re-build the derivation, even if the "build recipe" changes. It could also happen that the FOD is not reproducible on other platforms like darwin, so it can only be built in the specific environment where Mix produces the expected hash. These are some of the flaws of Nix (or rather peoples usage of Nix) that Eelo describes in https://github.com/NixOS/nix/issues/2270.

>  If you are interested in maintaining your different usage, I would be willing to help you get it merged

Nah, I have my own expression (part of my vendor copy of mixnix) and it works for my purposes. I was just confused because I used the nixpkgs buildMix for one dependency that mixnix didn't catch, and now buildMix was gone, but in fact I had another buildMix-like expression in my repository all along.

---

I disagree with DianaOlympos about that it's a problem for mixnix that the lockfile format is unstable. Sure, over the last two years there have been one or two changes, but it was not too hard to adapt for them, and even when it doesn't work this will not break builds of the already packaged versions of software. 

I think the best way to set up Elixir packaging in the more-distant future would be a Nix expression that can directly read the dependencies from a mix.lock file and translate that into many small FOD.
