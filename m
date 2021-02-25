From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 25 Feb 2021 12:42:57 +0000
Message-ID: <112477.c785867826@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-785867826
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @DianaOlympos I've checked again, and I need precisions on what you are suggesting.
> buildMix is using mix release and passing nodeDependencies externally.
> I'm not sure how to do it differently. If you have a suggestion, I'm open.

What I had in mind, was to have a separate package, where you compile the frontend, and then in the `buildMix` part, you can copy the compiled version over the source, for example in the `preBuild` phase. I would prefer letting package maintainer doing this, since Phoenix are only a part of Elixir projects, and each Phoenix project may have different frontend building system (NPM vs Yarn vs Webpack, etc.). The disadvantage, is that it might seem "hacky" to copy over the source, unfortunately. But this is what I've seen in nixpkgs to compile cross-language projects, so far.
