From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 26 Feb 2021 11:24:43 +0000
Message-ID: <112477.c786588593@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-786588593
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The problem that I see with passing the frontend before mix compile is run is that if you change something in the frontend assets, then you need to recompile your whole app, which is not ideal if you are asking me.
> 
> Do you mean that when developing the package changing an asset leads to recompiling the whole package? To me, that seems like a normal Nix drawback. From my understanding, this cannot be circumvented by separating the phases, we would need to have three separate derivations, which would complicate things, in my opinion.

I was under the impression that if you pass the same arguments to a function it would evaluate to the same results, even within a derivation. I might be wrong there. For me the advantage of passing front end assets after is that the compile step would have exactly the same elements and so would be cached? (not sure about this).
If that's not the case, then i agree with you, the only way would be to have 3 separate derivations which doesn't make sense 


> But when developing, I think most people would use the nix-shell, and in that case, `mix compile` wouldn't do anything, since it can reuse the build directory.
> 
> > I understand your point with regards to breaking compatibility, and it's a good one. I feel thought that if they update their nixpkgs, they will see the breakage and they should be able to fix it? Not sure what is the best way to proceed here.
> 
> If we want to break compatibility, I think nice thing we could do is to provide an easy fix, which is why I proposed the `dontFetchMixDeps` attribute.

I see your point. The other way would be to pass dependencies in the configure phase for example. Which is the behavior that seem to have taken place before, since buildMix was not fetching dependencies. I don't understand how it could have worked without copying dependencies to the /deps folder. I couldn't find this step anywhere. It makes me wonder really how this think could ever have worked in the past.

I agree with you on the fact that every other builder out there goes on to fetch dependencies. I personally don't think that many people use the current buildMix, so it would be better to not add weirdness to fix backward compatibility for non existing users.
