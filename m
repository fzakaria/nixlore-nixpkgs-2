From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkFont derivation for unified font packaging
Date: Fri, 26 Jun 2020 12:17:16 +0000
Message-ID: <91518.c650148304@nixpkgs.nixlore.dev>
In-Reply-To: <91518@nixpkgs.nixlore.dev>
References: <91518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91518#issuecomment-650148304
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this meant just for installing already built font files – I mean it does not make sense for fonts that have Makefiles.

It's not. It is essentially a specialized version of `mkDerivation` with a custom `installPhase` that works well for fonts. I disabled most phases by default as most font packages don't need them, but they can be enabled with no caveats and there are a couple of derivations in the second commit that do that already.

> Yes, they could still be useful. For example, there is pkgs.unscii which is huge: it contains rarely used formats live svg, woff and hex that I've split into an extra output.

Right. At the moment, there are lots of derivations that package their woffs, eots, svgs, depending on which other derivation they were cargo-culted from. There are also txts or pdfs with various content, I even saw an xlsx in there.

The point here is to allow us to make decisions about font packaging ("where do ttfs go?", "what chmod should font files have?", "how is fontconfig called?", "should woffs go in a separate output?") as a policy, that can be encoded in `mkFont` and documented.

I don't particularly care what those policies are, but the more consistent we can be, the more stable assumptions can be made by packagers as well as users :) See also the related [discourse](https://discourse.nixos.org/t/guidelines-on-packaging-fonts/7683/3) thread.
