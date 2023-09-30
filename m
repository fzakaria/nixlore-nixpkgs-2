From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roam-research: add aarch64-darwin and x86_64-darwin support
Date: Sat, 30 Sep 2023 19:15:03 +0000
Message-ID: <258236.c1741840340@nixpkgs.nixlore.dev>
In-Reply-To: <258236@nixpkgs.nixlore.dev>
References: <258236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258236#issuecomment-1741840340
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please change the `roam-research = callPackage ...` in `all-packages.nix` to 

```nix
  # Using import because otherwise `.override` would override the `default.nix` arguments.
  roam-research = import ../applications/office/roam-research {
    inherit stdenv callPackage;
  };
```

```nix
nix-repl> lib.functionArgs roam-research.override
{ callPackage = false; stdenv = false; }
```

```nix
nix-repl> lib.functionArgs roam-research.override
{ alsa-lib = false; atk = false; cairo = false; cups = false; dbus = false; dpkg = false; expat = false; fetchurl = false; gdk-pixbuf = false; glib = false; gtk3 = false; lib = false; libX11 = false; libXScrnSaver = false; libXcomposite = false; libXcursor = false; libXdamage = false; libXext = false; libXfixes = false; libXi = false; libXrandr = false; libXrender = false; libXtst = false; libdrm = false; libpulseaudio = false; libxcb = false; libxkbcommon = false; libxshmfence = false; mesa = false; nspr = false; nss = false; pango = false; stdenv = false; udev = false; }
```
