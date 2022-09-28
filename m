From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Wed, 28 Sep 2022 10:15:33 +0000
Message-ID: <191171.c1260692375@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1260692375
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I see the following possibilities how to fix this:

- Tell people to disable `checkMeta` when evaluating packages with custom attributes
- Move all those custom attributes off `meta` into [`passthru`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix#L53)
- Add some unchecked `metaPassthru` or `metaExtra` attribute
- Let `checkMeta` allow custom attributes in general
- Add `config.allowCustomMetaAttrs` or something which defaults to true
- Make `config.checkMeta` default to false again
- **(Edit, added later on):** Add `meta.dontCheckMeta` to opt out in individual derivations
