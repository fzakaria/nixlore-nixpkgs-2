From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 26 Feb 2021 11:41:13 +0000
Message-ID: <112477.c786596183@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-786596183
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me the advantage of passing front end assets after is that the compile step would have exactly the same elements and so would be cached? (not sure about this).

Unfortunately, Nix doesn't cache per-phase, only per-derivation. This allows you to do non-deterministic things in certain phases (like installing Hex, here), as long as the result is deterministic.

> I don't understand how it could have worked without copying dependencies to the /deps folder. I couldn't find this step anywhere. It makes me wonder really how this think could ever have worked in the past.

I think this is why we've seen several projects for compiling Mix projects in Nix, as you said people were most likely not using nixpkgs' `buildMix` at all.

> I agree with you on the fact that every other builder out there goes on to fetch dependencies. I personally don't think that many people use the current buildMix, so it would be better to not add weirdness to fix backward compatibility for non existing users.

Sounds good to me :+1:
