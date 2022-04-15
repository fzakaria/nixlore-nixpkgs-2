From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjxl-0.6.1 fails to build on i686 architechture in nixos-unstable
Date: Fri, 15 Apr 2022 10:43:35 +0000
Message-ID: <154832.c1100032877@nixpkgs.nixlore.dev>
In-Reply-To: <154832@nixpkgs.nixlore.dev>
References: <154832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154832#issuecomment-1100032877
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the options would be to add an override via overlay: https://nixos.wiki/wiki/Overlays

Something like (untested):

```nix
{ config, pkgs, lib, ... }:
{
   nixpkgs.overlays = [ (final: prev:
     libjxl = libjxl.overrideAttrs (oa: { NIX_CFLAGS_COMPILE = "-msse -mfpmath=sse"; })
   ) ];
}
```
