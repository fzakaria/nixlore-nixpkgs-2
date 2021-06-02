From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome extension "ddterm" does not work
Date: Wed, 02 Jun 2021 11:35:02 +0000
Message-ID: <125363.c852952391@nixpkgs.nixlore.dev>
In-Reply-To: <125363@nixpkgs.nixlore.dev>
References: <125363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125363#issuecomment-852952391
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try

```nix
(gnomeExtensions.ddterm.overrideAttrs (attrs: {
  nativeBuildInputs = attrs.nativeBuildInputs or [] ++ [
    wrapGAppsHook
  ];
  buildInputs = attrs.buildInputs or [] ++ [
    glib
    gtk3
    pango
    vte
  ];
}))
```
