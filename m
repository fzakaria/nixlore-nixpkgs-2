From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: "Obsidian" knowledge management tool
Date: Fri, 05 Jun 2020 17:55:48 +0000
Message-ID: <89089.c639668134@nixpkgs.nixlore.dev>
In-Reply-To: <89089@nixpkgs.nixlore.dev>
References: <89089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89089#issuecomment-639668134
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried installing it with the following code:

```nix
{ config, pkgs, lib, ... }:

let version = "0.6.4"; obsidian = pkgs.appimageTools.wrapType2 {
  name = "obsidian";
  src = pkgs.fetchurl {
    url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/Obsidian-${version}.AppImage";
    sha256 = "14yawv9k1j4lly9c5hricvzn9inzx23q38vsymgwwy6qhkpkrjcb";
  };
  extraPkgs = pkgs: with pkgs; [ hicolor-icon-theme wrapGAppsHook ];
};

in {
  programs.dconf.enable = true;
  users.users.avaq.packages = [ obsidian ];
}
```

But I ran into the same problem. I tried some stuff with the `wrapGAppsHook`, but I don't really understand what I'm doing and did not succeed.
