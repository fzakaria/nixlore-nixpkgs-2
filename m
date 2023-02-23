From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jazz2: init at 1.8.0
Date: Thu, 23 Feb 2023 12:27:35 +0000
Message-ID: <212426.c1441684513@nixpkgs.nixlore.dev>
In-Reply-To: <212426@nixpkgs.nixlore.dev>
References: <212426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212426#issuecomment-1441684513
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased on master, updated to 1.7.0 and content is now in a separate derivation called `jazz2-content` which allows `jazz2` to no longer depend on current-system and instead uses nix store. src gets patched in `game.nix` so cmake won't make another useless copy of content in game derivation

I also got rid of propagated build inputs because it looks like these simply weren't needed. Please review, I think that this can get merged now.
