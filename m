From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/direnv: init
Date: Mon, 26 Sep 2022 12:08:50 +0000
Message-ID: <192667.c1257934618@nixpkgs.nixlore.dev>
In-Reply-To: <192667@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667#issuecomment-1257934618
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This generally looks okay.
I would like to see the addition of something like `programs.direnv.initExtra` that allows the user to specify the additional direnv snippets they're using. The way we're overriding `DIRENV_CONFIG` now makes that impossible (and so the additional snippet that I use that changes where caches are stored is not available at all with this configuration method).

I will say though that I'm not completely sure I see the need to introduce this.
Direnv is somewhat explicitly a user-level tool.
nix-direnv changes this user-level tool a bit to enable caching.
That caching is still useful even if they're occasionally garbage collected without the user knowing.

All of this to say that the system changes are *good* but not wholly necessary to eek out use from nix-direnv.
That being said: I support this change, but I don't think such a simple approach as we see here is as useful in the general sense as @infinisil maybe hopes it'll be?
