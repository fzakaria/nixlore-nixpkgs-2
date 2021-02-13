From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neofetch returns the wrong icon theme
Date: Sat, 13 Feb 2021 14:40:54 +0000
Message-ID: <108903.c778628506@nixpkgs.nixlore.dev>
In-Reply-To: <108903@nixpkgs.nixlore.dev>
References: <108903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108903#issuecomment-778628506
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any warnings?

No

---

Sadly I still can't get it to work. D-Bus service is enabled `programs.dconf.enable = true`

What I've tried:

```nix
{ neofetch, dconf }:
neofetch.overrideAttrs (oldAttrs: {
  buildInputs = [ dconf ];
})
```

```nix
{ neofetch, makeWrapper, lib, dconf }:
neofetch.overrideAttrs (oldAttrs: {
  nativeBuildInputs = [ makeWrapper ];

  postInstall = ''
    wrapProgram $out/bin/neofetch \
      --prefix XDG_DATA_DIRS : "$out/share" \
      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS" \
      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
      --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules"
  '';
})
```

```nix
{ neofetch, makeWrapper, lib, dconf }:
neofetch.overrideAttrs (oldAttrs: {
  nativeBuildInputs = [ makeWrapper ];

  postInstall = ''
    wrapProgram $out/bin/neofetch \
      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
      --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules"
  '';
})
```

```nix
{ neofetch, makeWrapper, lib, dconf }:
neofetch.overrideAttrs (oldAttrs: {
  nativeBuildInputs = [ makeWrapper ];

  postInstall = ''
    wrapProgram $out/bin/neofetch \
      --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules"
  '';
})
```

```nix
{ neofetch, makeWrapper, lib, dconf, gsettings-desktop-schemas }:
neofetch.overrideAttrs (oldAttrs: {
  nativeBuildInputs = [ makeWrapper ];

  postInstall = ''
    wrapProgram $out/bin/neofetch \
      --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules" \
      --prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}
  '';
})
```
