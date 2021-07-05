From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All audio output devices gone after recent update
Date: Mon, 05 Jul 2021 21:32:08 +0000
Message-ID: <128893.c874338727@nixpkgs.nixlore.dev>
In-Reply-To: <128893@nixpkgs.nixlore.dev>
References: <128893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128893#issuecomment-874338727
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica: In the meantime you could use `system.replaceRuntimeDependencies` like this:

```nix
{ pkgs, lib, ... }:

{
  system.replaceRuntimeDependencies = lib.singleton {
    original = pkgs.alsa-lib;
    replacement = pkgs.alsa-lib.overrideAttrs (drv: {
      # NOTES:
      #
      # Since the store paths are replaced in the system closure, we can't use
      # "1.2.5.1" here because it would result in a different length.
      #
      # Additionally, the assertion here is to make sure that once version
      # 1.2.5.1 hits the system we get an error and can remove this altogether.
      version = assert pkgs.alsa-lib.version == "1.2.5"; "1.2.X";
      src = pkgs.fetchurl {
        url = "mirror://alsa/lib/${drv.pname}-1.2.5.1.tar.bz2";
        hash = "sha256-YoQh2VDOyvI03j+JnVIMCmkjMTyWStdR/6wIHfMxQ44=";
      };
    });
  };
}
```
