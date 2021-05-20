From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mixRelease: integrate mix2nix
Date: Thu, 20 May 2021 11:37:02 +0000
Message-ID: <123606.c845012954@nixpkgs.nixlore.dev>
In-Reply-To: <123606@nixpkgs.nixlore.dev>
References: <123606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123606#issuecomment-845012954
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must admit, I am quite confused by this PR. If I understood correctly, this is a continuation from #122374, is that correct?

From my very brief exchange with @ydlr (https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-841685876), it seemed their intention was to reintroduce `buildMix` because the disappearance of this function broke things outside of nixpkgs, which I think is a very fair reason.

We had some discussions in #105002 about whether we should go the FOD or the "generate a .nix file" route, and since the mix.lock file is unspecified and that dependencies can produce different outputs depending on the top-level application environment, we decided do go for the FOD route. I am still unsure as to what changed in the meantime to justify removing the FOD method.

I am strongly against removing the FOD simply because I cannot invest the time to maintain 122 dependencies for Mobilizon, nor can I inspect the code of these 122 dependencies to check whether each one of them don't use their environment at compile time. From my viewpoint, using every medium to large-size Elixir project would be unmaintainable using this method.

One way to remove the FOD without having these build-time issues would be to generate a deps.nix that does not compile each dependency (therefore removing the use of `buildMix`), but this would still use the unspecified `mix.lock`, so I would still be a bit hesitant, but that would remove the need to manually maintain large sets of hex projects.

Please let me know if my worries are beside the point, or if I've missed something big.
