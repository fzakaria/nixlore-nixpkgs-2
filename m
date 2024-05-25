From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: findimagedupes
Date: Sat, 25 May 2024 18:42:30 +0000
Message-ID: <222284.c2131388536@nixpkgs.nixlore.dev>
In-Reply-To: <222284@nixpkgs.nixlore.dev>
References: <222284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222284#issuecomment-2131388536
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stunkymonkey I found a workaround (I don't know if it is appropriate).

1. Change
https://github.com/NixOS/nixpkgs/blob/9ef5b7d793a0ac1f1742696b5ec668169ff9c80d/pkgs/tools/graphics/findimagedupes/default.nix#L1
to
```nix
{ lib, stdenv, fetchurl, makeWrapper, perl, perlPackages, installShellFiles, libxcrypt }:
```
2. Change
https://github.com/NixOS/nixpkgs/blob/9ef5b7d793a0ac1f1742696b5ec668169ff9c80d/pkgs/tools/graphics/findimagedupes/default.nix#L33
to
```nix
      --replace "DIRECTORY => '/usr/local/lib/findimagedupes';" "DIRECTORY => '/tmp'; use Inline C => config => ccflagsex => \"-I${libxcrypt}/include\";" \

```

Reference: https://metacpan.org/dist/Inline-C/view/lib/Inline/C.pod#C-CONFIGURATION-OPTIONS

findimagedupes is still better for my use case because it is a command line utility but the python variant is not.
