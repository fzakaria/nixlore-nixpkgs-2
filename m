From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.gi-adwaita build stuck
Date: Tue, 12 Apr 2022 00:11:04 +0000
Message-ID: <164686.c1095719590@nixpkgs.nixlore.dev>
In-Reply-To: <164686@nixpkgs.nixlore.dev>
References: <164686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164686#issuecomment-1095719590
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty bad, actually. We hold back a few core `haskell-gi` libraries to their 3.x versions in `stackage.yaml`, which breaks anything that needs the 4.x versions. So not only is `gi-adwaita` broken, but anything needing the 4.x versions of the following:

- `gi-gdk`
- `gi-gdkx11` (the comment in preferred-versions override is out-of-date)
- `gi-gtk`

One idea to solve this is to teach `hackage2nix` to resolve version constraints and create our own aliases (`gi-gtk3`, `gi-gtk4`, etc).
