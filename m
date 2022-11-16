From: "JuJulius-Pepperwood" <JuJulius-Pepperwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fortune: Revert add an option to let user use offensive
Date: Wed, 16 Nov 2022 14:12:04 +0000
Message-ID: <201391.c1317085768@nixpkgs.nixlore.dev>
In-Reply-To: <201391@nixpkgs.nixlore.dev>
References: <201391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201391#issuecomment-1317085768
X-GitHub-Login: JuJulius-Pepperwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what its worth, the ubuntu response on their side:
https://twitter.com/ubuntu/status/1592842830359461888

>The swastika makes it actually illegal in Germany! 

This got me thinking. Say I am a user of nixpkgs in [Germany](https://en.wikipedia.org/wiki/Bans_on_Nazi_symbols). I like fortune, and I install the default package. One day, there is a cache miss, or I want to update fortune so I run nix-build. In this case, the derivation in nixpkgs realizes the fortune _source archive_ in my nix store, which completely unbeknownst to me includes nazi symbolism.

If my computer is searched for whatever reason by authorities, I am exposed to  _risk_. The risk is that I can end up in a legally involved situation.

Or more importantly, any NixOS server that has built and still builds the default fortune has fetched and holds an archive with nazi symbolism. Is that server in Germany, exposed to German laws? Is that server paid for by a company that doesn't want want to be exposed to such a situation? There is legal and publicity risk now.

Due to all this, I am changing my position. It is irrelevant whether withOffensive is there or not. The nixpkgs recipe must be changed immediately stop fetching from this upstream and fetch from an upstream that doesn't have these in the first place. 
Imo nixpkgs unknowingly stepped into something bad with the source fetching. Let's undo that now, and only then start discussing how bad it actually was, if at all, and in what terms it can be re-introduced.
