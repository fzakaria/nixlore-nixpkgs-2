From: "x418" <x418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: 2022.3.2 -> 2022.3.3
Date: Tue, 21 Mar 2023 22:22:41 +0000
Message-ID: <220285.c1478674281@nixpkgs.nixlore.dev>
In-Reply-To: <220285@nixpkgs.nixlore.dev>
References: <220285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220285#issuecomment-1478674281
X-GitHub-Login: x418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone is as impatient as me, this is my overlay

```
{
  config,
  pkgs,
  lib,
  ...
}: {
  nixpkgs.overlays = [
    (final: prev: {
      # Override jetbrains idea-ultimate until the newer version is available
      jetbrains =
        prev.jetbrains
        // {
          idea-ultimate = prev.jetbrains.idea-ultimate.overrideAttrs (_: {
            version = "2022.3";
            src = prev.fetchurl {
              url = "https://download-cdn.jetbrains.com/idea/ideaIU-2022.3.3.tar.gz";
              sha256 = "sha256-wwK9hLSKVu8bDwM+jpOg2lWQ+ASC6uFy22Ew2gNTFKY=";
            };
          });
        };
    })
  ];
}
```
