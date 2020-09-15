From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 15:02:46 +0000
Message-ID: <98044.c692775487@nixpkgs.nixlore.dev>
In-Reply-To: <98044@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#issuecomment-692775487
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems you've done the opposite of https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488718323 suggestion.
`gobject-introspection` belongs in `nativeBuildInputs` because we need its setup-hook, but it's not a python-modules so it shouldn't be propagated. You will however notice if `gobject-introspection` is only in `nativeBuildInputs` it won't work, and that's because the setup-hook is broken with `strictDeps` in the python application deriver https://github.com/NixOS/nixpkgs/issues/56943. So adding https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/tools/audio/mpdris2/default.nix#L16 will also be necessary (comment also please)
