From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome ISO: limit exceeded
Date: Mon, 14 Feb 2022 20:39:43 +0000
Message-ID: <141521.c1039535209@nixpkgs.nixlore.dev>
In-Reply-To: <141521@nixpkgs.nixlore.dev>
References: <141521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141521#issuecomment-1039535209
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can run `nix-tree` on the closure that the image is built from:

```sh
nix-tree "$(nix-build -E '(import nixos/lib/eval-config.nix {
  modules = [
    nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
  ];
}).config.isoImage.storeContents')"
```
