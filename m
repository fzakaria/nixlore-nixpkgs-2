From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supersonic: add darwin support
Date: Wed, 11 Oct 2023 18:17:31 +0000
Message-ID: <260484.c1758240698@nixpkgs.nixlore.dev>
In-Reply-To: <260484@nixpkgs.nixlore.dev>
References: <260484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260484#issuecomment-1758240698
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can generally always rewrite it to work with the standard `callPackage`. In this case:

```nix
{
  lib,
  stdenv,
  buildGoModule,
  darwin,
  ...
}:
let
  inherit (darwin.apple_sdk_11_0.frameworks)
    UserNotifications;
in
buildGoModule {
  # ...
  buildInputs = [
    # ...
  ]
  ++ lib.optional stdenv.isDarwin UserNotifications;
}
```
