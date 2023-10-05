From: "cjbayliss" <cjbayliss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenMW not launching
Date: Thu, 05 Oct 2023 00:09:21 +0000
Message-ID: <252760.c1747820076@nixpkgs.nixlore.dev>
In-Reply-To: <252760@nixpkgs.nixlore.dev>
References: <252760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252760#issuecomment-1747820076
X-GitHub-Login: cjbayliss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is a temporary workaround:

```nix
{ config, pkgs, ... }:

with pkgs;
let
  openmw-with-qt = openmw.overrideAttrs (_: rec { dontWrapQtApps = false; });
in {
  # ...
  # I'm using home-manager, but environment.systemPackages should work too
  home.packages = with pkgs; [
    # ...
    openmw-with-qt
    # ...
  ];
}
```
