From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-manager stopped working after last upgrade (file 'home-manager/home-manager/home-manager.nix' was not found in the Nix search path)
Date: Fri, 09 Jun 2023 23:02:46 +0000
Message-ID: <236940.c1585223723@nixpkgs.nixlore.dev>
In-Reply-To: <236940@nixpkgs.nixlore.dev>
References: <236940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236940#issuecomment-1585223723
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that 2023-04-02 version doesn't have this issue but it fails with different error:

```error:
       … while calling the 'derivationStrict' builtin

         at //builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/9vd2hxga5my2b86ikjahix73dd9v80n9-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'

         at /nix/store/9vd2hxga5my2b86ikjahix73dd9v80n9-nixos/nixos/pkgs/build-support/trivial-builders/default.nix:87:14:

           86|       enableParallelBuilding = true;
           87|       inherit buildCommand name;
             |              ^
           88|       passAsFile = [ "buildCommand" ]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: value is null while a Boolean was expected
```
