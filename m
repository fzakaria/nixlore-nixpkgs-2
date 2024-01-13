From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus-open-any-terminal appears not to create relevant schemas
Date: Sat, 13 Jan 2024 21:11:07 +0000
Message-ID: <259586.c1890769845@nixpkgs.nixlore.dev>
In-Reply-To: <259586@nixpkgs.nixlore.dev>
References: <259586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259586#issuecomment-1890769845
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this does not solve the problem of missing schemas, here is how with Home Manager nautilus-open-any-terminal can be configured:
```Nix
{ config, pkgs, ... }:
{
  programs.dconf.enable = true;
  home-manager.users.<USERNAME> = { osConfig, config, pkgs, ... }: {
    dconf.settings = {
      "com/github/stunkymonkey/nautilus-open-any-terminal" = {
        terminal = "gnome-terminal";
      };
    };
  };
}
```
