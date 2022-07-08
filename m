From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibletime: 3.0.2 -> 3.0.3
Date: Fri, 08 Jul 2022 10:30:31 +0000
Message-ID: <180606.c1178826951@nixpkgs.nixlore.dev>
In-Reply-To: <180606@nixpkgs.nixlore.dev>
References: <180606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180606#issuecomment-1178826951
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The qt package sets redefine `mkDerivation` without regard for the possibility of taking a function as an argument.

These `mkDerivation` functions could be adapted to support it, but all they do is add `wrapQtAppsHook`, so a simpler solution is to just use the normal `mkDerivation` and add `wrapQtAppsHook` yourself. So that's moving away from a form of inheritance (a "hierarchy" of `mkDerivation` functions) to composition, which is better.

Actually some packages, including this one, already explicitly list `wrapQtAppsHook`, so they depend on that hook twice (whatever that entails...) and could just switch to `stdenv.mkDerivation`, thereby removing the duplication.
