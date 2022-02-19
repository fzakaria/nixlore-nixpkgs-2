From: "muni-corn" <muni-corn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `remarshal` failed to be installed
Date: Sat, 19 Feb 2022 22:57:28 +0000
Message-ID: <159522.c1046119583@nixpkgs.nixlore.dev>
In-Reply-To: <159522@nixpkgs.nixlore.dev>
References: <159522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159522#issuecomment-1046119583
X-GitHub-Login: muni-corn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a workaround to get `remarshal` working for now? Tried to use an overlay to override it with the version from `nixos-unstable-small` but that didn't work.

```
      nextOverlay = final: prev:
        let
          next-pkgs = import nixos-unstable-small { inherit (prev) system; };
        in
        {
          inherit (next-pkgs) kitty remarshal;
        };
```
