From: "pp5x" <pp5x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome extension brightness-control-using-ddcutil not patched
Date: Tue, 23 Nov 2021 14:18:06 +0000
Message-ID: <146926.c976600886@nixpkgs.nixlore.dev>
In-Reply-To: <146926@nixpkgs.nixlore.dev>
References: <146926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146926#issuecomment-976600886
X-GitHub-Login: pp5x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, indeed it is not available on the stable `nixpkgs`. I am closing.

Here is the fix in case someone else is running into the same beginner issue.
```nix
# configuration.nix
{ config, pkgs, ... }:

let
  unstable = import <nixos-unstable> {};
in {
  environment.systemPackages = with pkgs; [
    unstable.gnomeExtensions.brightness-control-using-ddcutil
  ];
}
```
