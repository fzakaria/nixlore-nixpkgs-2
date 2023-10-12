From: "Theaninova" <Theaninova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Thu, 12 Oct 2023 11:17:10 +0000
Message-ID: <257063.c1759413342@nixpkgs.nixlore.dev>
In-Reply-To: <257063@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#issuecomment-1759413342
X-GitHub-Login: Theaninova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for working on this! Can confirm the package to be working using this in my `configuration.nix`

```nix
  environment.systemPackages =
    let
      lunarvim = (pkgs.callPackage (import (builtins.fetchurl {
        url = "https://raw.githubusercontent.com/NixOS/nixpkgs/266e0f99a483d8e699f32b050c55981fd950de70/pkgs/by-name/lu/lunarvim/package.nix";
        sha256 = "fa44f06a517c686d181f35ee255d4e0c00c6f52473cf1a3b9586c4e511efb7d7";
      })) {}).overrideAttrs(prev: {
        patches = [(
	  pkgs.fetchurl {
            url = "https://github.com/LunarVim/LunarVim/commit/d187cbd03fbc8bd1b59250869e0e325518bf8798.patch";
            sha256 = "00677d3d5a4882d7ee5709e0494a5d8f7c58cea8bdcf467ce59222f9cc493366";
	  }
	)];
      });
    in
      with pkgs; [
        lunarvim
      ]
```
