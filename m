From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using `python.withPackages` overrides are lost.
Date: Wed, 09 Feb 2022 11:54:53 +0000
Message-ID: <157958.c1033681250@nixpkgs.nixlore.dev>
In-Reply-To: <157958@nixpkgs.nixlore.dev>
References: <157958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157958#issuecomment-1033681250
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following shows how you can still access the overridden set:
```
$ nix eval --impure --expr '(let python = (import (fetchTarball "channel:nixos-21.11") {}).python3.override {packageOverrides=(self: super: {mymatplotlib=super.matplotlib;}); self = python;}; in python.withPackages(ps: [])).python.pkgs.mymatplotlib.pname'
```
The reason it was not working for you was because you did not pass the overridden interpreter to itself. The Nixpkgs manual shows that when correctly overriding that is needed.
