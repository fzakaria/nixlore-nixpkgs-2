From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: make the build reproducible
Date: Mon, 09 Jan 2023 15:16:09 +0000
Message-ID: <208103.c1375776884@nixpkgs.nixlore.dev>
In-Reply-To: <208103@nixpkgs.nixlore.dev>
References: <208103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208103#issuecomment-1375776884
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sorry for commenting on an already merged PR

No problem!

> I'm simply not sure of this should be addressed in nixpkgs or in neovim.
> there is an upstream PR that would make the patches obsolete (I think): https://github.com/neovim/neovim/pull/21586

Long-term this should be addressed upstream as much as possible. I developed the nixpkgs patch in tandem with the neovim PR you link to, they should be mostly a rebased version of the same change (though they have since diverged slightly). I do think it's legitimate to include this change in nixpkgs while waiting for the upstream change to be accepted/released.

> It only manifests itself if you try to use the flake that is part of the neovim repository, which is used to build nightly versions: https://github.com/neovim/neovim/blob/9cd7edc6ad884f59b0be9dda3523ff88f4dca705/contrib/flake.nix#L13 They override attributes of the nixpkgs version, which pulls in the patches in this PR.

Ah, I didn't realize that. In general I don't think you can assume that a nix derivation for one version should also work for another, so it's OK if there's some tweaks needed to make that flake work. It would be nice to make that easy, though. Not sure what would be the easy way to do that, though - could you 'filter' the patches in the `overrideAttrs` and exclude this one explicitly?
