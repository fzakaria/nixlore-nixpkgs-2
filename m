From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry2nix: fix override bootstrapped-pip
Date: Tue, 28 Feb 2023 00:48:56 +0000
Message-ID: <218399.c1447363004@nixpkgs.nixlore.dev>
In-Reply-To: <218399@nixpkgs.nixlore.dev>
References: <218399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218399#issuecomment-1447363004
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should probably go upstream as well: https://github.com/nix-community/poetry2nix/blob/master/overrides/default.nix

`python3.pkgs.override` is found in one more place, but I can't tell if a fix is needed.
```
          # If "wheel" is built from source
          sourcePackage = ((
            pkgs.python3.pkgs.override {
              python = self.python;
            }
          ).wheel.override {
            inherit (self) buildPythonPackage bootstrapped-pip setuptools;
          }).overrideAttrs (old: {
            inherit (super.wheel) pname name version src;
          });

```
