From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus-python not loading python-extension
Date: Thu, 30 Jan 2025 15:01:45 +0000
Message-ID: <126074.c2624738791@nixpkgs.nixlore.dev>
In-Reply-To: <126074@nixpkgs.nixlore.dev>
References: <126074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126074#issuecomment-2624738791
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason I had to add:

```
environment = {
  sessionVariables.NAUTILUS_4_EXTENSION_DIR = "${pkgs.nautilus-python}/lib/nautilus/extensions-4";];
};
```

to my settings although it should be set by gnome? https://github.com/NixOS/nixpkgs/blob/7eed5cda8d45e1a0def0db553e6b76311f9961bf/nixos/modules/services/x11/desktop-managers/gnome.nix#L468

But with that, it works. Maybe this helps others :)
