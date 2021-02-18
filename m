From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Thu, 18 Feb 2021 20:50:53 +0000
Message-ID: <112928.c781626300@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-781626300
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple things here:
 - This would introduce a significant amount of work for the maintainer with each version of gcc, as the profile would need to be regenerated for each version of gcc (and arguably for each dependency tree change of the gcc build)
 - This inherently goes against some of the principles of reproducible-builds:
    The motivation behind the Reproducible Builds project is therefore to allow verification that no vulnerabilities or backdoors have been introduced during this compilation process. By promising identical results are always generated from a given source, this allows multiple third parties to come to a consensus on a “correct” result, highlighting any deviations as suspect and worthy of scrutiny.
    https://reproducible-builds.org/

That being said, if that's the road nixos want to take, I can have a look.
