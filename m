From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: crashes on startup
Date: Thu, 23 Feb 2023 17:55:11 +0000
Message-ID: <215082.c1442197390@nixpkgs.nixlore.dev>
In-Reply-To: <215082@nixpkgs.nixlore.dev>
References: <215082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215082#issuecomment-1442197390
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I run it like this, it works:
> 
> ```
> QT_PLUGIN_PATH= ./result/bin/freecad
> ```

This problem exists when one installs FreeCAD 20.2 from nixOS/unstable on a nixOS/22.11 system, your workaround worked for me:
```sh
nix-env -f channel:nixpkgs-unstable -iA freecad # Install Unstable in user space
which freecad # Confirm source /home/deftdawg/.nix-profile/bin/freecad
QT_PLUGIN_PATH="" freecad # Unset Qt Plugin Path workaround
```
