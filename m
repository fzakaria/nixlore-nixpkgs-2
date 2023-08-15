From: "asininemonkey" <asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: gnomeExtensions.extension-list - GLib.FileError
Date: Tue, 15 Aug 2023 10:37:57 +0000
Message-ID: <228504.c1678734236@nixpkgs.nixlore.dev>
In-Reply-To: <228504@nixpkgs.nixlore.dev>
References: <228504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228504#issuecomment-1678734236
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @piegamesde. Not yet using flakes but have now got this working using just the following in my NixOS config:

```
{ config, ... }:

let
  nixos-unstable = fetchTarball "https://github.com/nixos/nixpkgs/archive/nixos-unstable.tar.gz";
in

{
  nixpkgs.overlays = [
    (self: super: {
      inherit (import nixos-unstable {
        config = config.nixpkgs.config;
      }) gnomeExtensions;
    })
  ];
}
```
