From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl - add wrapper with output derivation overridable
Date: Fri, 11 Feb 2022 14:17:45 +0000
Message-ID: <158018.c1036258284@nixpkgs.nixlore.dev>
In-Reply-To: <158018@nixpkgs.nixlore.dev>
References: <158018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158018#issuecomment-1036258284
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stongly agree with @lilyball here: The current opt-in solution is a non-starter UX wise.

> which will not work unless the package also uses https://github.com/NixOS/nixpkgs/pull/119942 (if this change is compatible with that) or the user also updates url

@jtojnar Can you please explain why it wouldn't work as-is?

------

I don't understand where the performance regression comes from, since I assume it would only cost us where we actually use `override`? If `makeOverridable` has a fixed cost to all calls, then could we reduce it by removing the `makeOverridable` from the `callPackage`?
