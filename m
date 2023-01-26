From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura - epub plugin doesn't seem to be loaded/handling epub files
Date: Thu, 26 Jan 2023 04:28:02 +0000
Message-ID: <210119.c1404552740@nixpkgs.nixlore.dev>
In-Reply-To: <210119@nixpkgs.nixlore.dev>
References: <210119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210119#issuecomment-1404552740
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The zathura I get with `nix run github:nixos/nixpkgs/nixos-22.11#zathura` seems to open epub files file.

This is very much a guess, but can you try adding this to your configuration.nix?
```
  environment.systemPackages = [ pkgs.shared-mime-info ];
  environment.pathsToLink = [
    "/share/mime"
  ];
```
If the issue is zathura's filetype detection, this might fix it.
