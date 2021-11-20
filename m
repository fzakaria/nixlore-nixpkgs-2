From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libSDL2 does not ship SDL2 `.a` files when built
Date: Sat, 20 Nov 2021 22:07:17 +0000
Message-ID: <146759.c974718200@nixpkgs.nixlore.dev>
In-Reply-To: <146759@nixpkgs.nixlore.dev>
References: <146759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146759#issuecomment-974718200
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting - I think this is because the SDL2 builder tries to delete extraneous static libraries:

https://github.com/NixOS/nixpkgs/blob/595dde5dbe42f2ca60cb2e5e7454fa3076e86610/pkgs/development/libraries/SDL2/default.nix#L98

But libSDL2main.a is "special" because it doesn't have a corresponding .so, so I think we should always keep that one.
