From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xpra: "ValueError: Namespace Gtk not available" (gobject-introspection vs gtk3)
Date: Mon, 08 Aug 2022 10:07:36 +0000
Message-ID: <185651.c1207924062@nixpkgs.nixlore.dev>
In-Reply-To: <185651@nixpkgs.nixlore.dev>
References: <185651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185651#issuecomment-1207924062
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, doing this in `~/.nixpkgs/config.nix` seems to work:
```nix
{
  packageOverrides = super: {
    xpra = super.xpra.overrideAttrs (orig: {
      nativeBuildInputs = orig.nativeBuildInputs ++ [super.gobject-introspection];
    });
  };
}
```

Trying this specifically was inspired by:
* #184567

I am very likely to forget about this btw (just wanted to get this working somehow so I can GC the old generation), so feel free to open a PR if you run into this (should just require adding `gobject-introspection` to `xpra`'s `nativeBuildInputs`).
