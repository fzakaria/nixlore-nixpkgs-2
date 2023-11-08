From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Wed, 08 Nov 2023 09:25:51 +0000
Message-ID: <253203.c1801400100@nixpkgs.nixlore.dev>
In-Reply-To: <253203@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#issuecomment-1801400100
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In your NixOS configuration.nix (or corresponding flake), is `services.gnome.glib-networking.enable = true`?

It wasn't (it isn't enabled on KDE Plasma, the DE I'm using), and that was the culprit: the problems were fixed once I enabled it.
`glib-networking` can be removed from `runtimeDeps`, it doesn't do anything.

I think it'd be a good idea to open a PR to enable it by default on Plasma... (I'll do it)
