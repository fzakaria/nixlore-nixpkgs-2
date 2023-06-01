From: "PuercoPop" <PuercoPop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerApp is unable to install/build gem from a git source
Date: Thu, 01 Jun 2023 01:25:49 +0000
Message-ID: <128223.c1571187708@nixpkgs.nixlore.dev>
In-Reply-To: <128223@nixpkgs.nixlore.dev>
References: <128223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128223#issuecomment-1571187708
X-GitHub-Login: PuercoPop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue today. Both in my scenario and the recipe above the issue happens bundlerApp tries to [install the man pages](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/bundler-app/default.nix#L71) of the gem. The directory find is call with doesn't exist. While I don't know the proper way to fix bundlerApp, a work around is to set the installManpages attributes to false. ej.

```nix
{ pkgs ? import (fetchTarball https://github.com/NixOS/nixpkgs/archive/ff5da29a3ffc3b2a37386f8904b63ca861716d2f.tar.gz) { }
}:

pkgs.bundlerApp
{
  pname = "mdl";
  gemdir = ./.;
  exes = [ "mdl" ];
  installManpages = false;
}
```
