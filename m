From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sat, 19 Feb 2022 22:53:08 +0000
Message-ID: <160960.c1046119133@nixpkgs.nixlore.dev>
In-Reply-To: <160960@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#issuecomment-1046119133
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having it self-update doesn't feel nice to me, you're missing most of the point of nix and you can't test against our deps. Since there is a fork which doesn't insist on this, what is the benefit of having a multimc package?

As a NixOS user, I understand the concern with having packages that self-update, but as mentioned in my motivation for this change, this software is prone to breakage by 3rd parties, and would see little benefit from a lot of what NixOS provides for most packages. For example, any version of MultiMC over a few months old is likely to have serious issues, or not work at all, so it would be pointless to pin to a specific version.

The automatic updates allow upstream to resolve these issues quickly without waiting on packagers to update.

The benefit of having this package is that in our support channels, we have a package that we can point NixOS users at which operates in a fairly "normal" way that people who have volunteered to support this software already understand, whether they use NixOS or not. It also provides Java at consistent paths, unlike what you would get by using `steam-run` for example.


> This could be provided as an unofficial flake/overlay somewhere instead. I don't think it's really getting any of the usual benefits of being in nixpkgs as nothing can be tested and you can't verify it will really work with the provided deps.

I will certainly do this if this can't be merged here, but I think it would be easier on everyone to just have this available without users having to add an overlay.

> If this does go in, I think it should get a new attrpath `multimc-bin` in keeping with other upstream binary packages and keep the notice about the alternative polymc so that users know they can use a package that is packaged normally.

I'm certainly open to doing this. It would be more consistent. I'll wait and see what other people have to say though.
