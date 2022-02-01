From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Tue, 01 Feb 2022 20:12:43 +0000
Message-ID: <143820.c1027244107@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#issuecomment-1027244107
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem we're trying to solve here is that multiple instances of build systems that use system average load as a metric to limit how many jobs they run creates fairly hefty oscillations of under- and overutilization of the builder. dynamic derivations and recursive nix have a good chance of being able to solve that, once every major build system has a translator to a derivation per build step. parallel linkers may even be detrimental in such cases unless we teach nix something like job weight, to avoid the rust situation nowadays where we start `ncpu` cargo instances and each of those starts `ncpu` build threads.

we're not disagreeing that all of those things are better solutions than this here. they're just *far away*.
