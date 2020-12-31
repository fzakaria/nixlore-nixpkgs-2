From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herbe: init at 1.0.0
Date: Thu, 31 Dec 2020 17:18:24 +0000
Message-ID: <107892.c753009243@nixpkgs.nixlore.dev>
In-Reply-To: <107892@nixpkgs.nixlore.dev>
References: <107892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107892#issuecomment-753009243
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wishfort36 If you're using `{ stdenv, lib, fetchFromGitHub, libX11, libXft, freetype, patches ? [ ],
  extraLibs ? [ ] }:` you need to use `override` and not `overrideAttrs`. `overrideAttrs` is for those cases when you want to modify the derivation itself, not the input parameters.

In this case you want to (sorry if this is wrong, I am doing it by head, I may forgetting something):

```nix
{
  packageOverrides = pkgs: rec {
    herbe = pkgs.herbe.override ({
      patches = [ /home/wishfort36/21.diff ];
      extraLibs = with pkgs; [ xorg.libXrandr ];
    });
  };
}
```
