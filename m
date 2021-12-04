From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.x11-gestures: can't find Touchegg
Date: Sat, 04 Dec 2021 16:47:59 +0000
Message-ID: <148457.c986056766@nixpkgs.nixlore.dev>
In-Reply-To: <148457@nixpkgs.nixlore.dev>
References: <148457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148457#issuecomment-986056766
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, there is no need to patch the code, adding the right path to `$XDG_CONFIG_DIRS` should be enough.

Sadly I don't think we can set `$XDG_CONFIG_DIRS` in a way that this would work for everyone. We can expose `$XDG_CONFIG_DIRS` on NixOS itself using a module or something, however it wouldn't work for users of Nix package manager. An alternative is to wrap the binary, however in this case it is JavaScript file and not an executable, so it wouldn't also work.

I don't see another way to do this properly in nixpkgs unless we patch the binary.
