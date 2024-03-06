From: "cloudspinner" <cloudspinner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosh: When installed via nix-env on linux server, client returns "The locale requested by LANG=en_US.UTF-8 isn't available here"
Date: Wed, 06 Mar 2024 09:56:58 +0000
Message-ID: <90523.c1980492058@nixpkgs.nixlore.dev>
In-Reply-To: <90523@nixpkgs.nixlore.dev>
References: <90523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90523#issuecomment-1980492058
X-GitHub-Login: cloudspinner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exporting LOCALE_ARCHIVE in `.profile` did not work for me neither.

For anyone else wanting to wrap mosh-server when using home-manager (non-NixOS), this did the trick:

```nix
# home.nix
{ config, pkgs, lib, ... }:
let
  mosh = pkgs.mosh.overrideAttrs (oldAttrs: {
    postInstall = oldAttrs.postInstall + ''
      wrapProgram $out/bin/mosh-server \
        --set LOCALE_ARCHIVE "${pkgs.glibcLocales}/lib/locale/locale-archive"
    '';
   });
in
{
  home.packages = [
    pkgs.hello
    pkgs.cowsay
    mosh
  ];
  …
}
```
