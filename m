From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/release.nix: include ocamlPackages in nixpkgs:trunk again
Date: Sat, 24 Jul 2021 20:57:23 +0000
Message-ID: <126934.c886110531@nixpkgs.nixlore.dev>
In-Reply-To: <126934@nixpkgs.nixlore.dev>
References: <126934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126934#issuecomment-886110531
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How so we do not have a build capacity shortage anymore? Did our capacity increase? Did we start building other things less?

I'm not familiar with the situation when this was introduced in 2016, but I can't imagine it is still the same. I think it should be fine to build the `ocamlPackages` (singular!) package set, since it builds fairly quickly (last time I checked it was about 1h for a full build). I guess we may struggle on darwin more, I'd be fine with making it darwin only if easily possible in the `release.nix` expression.

> Related #115246.

I'll go ahead and close this PR, it is quite hacky and I do agree it has an unnecessarily high impact: Since it recursed into all ocaml package set, it would have added 14 additional ocaml package sets. This PR only adds the default one, so only adds 1/14 of the builds.
