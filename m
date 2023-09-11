From: "LateNightIceCream" <LateNightIceCream@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Platformio does not work with esp-idf feature
Date: Mon, 11 Sep 2023 08:57:05 +0000
Message-ID: <227230.c1713462072@nixpkgs.nixlore.dev>
In-Reply-To: <227230@nixpkgs.nixlore.dev>
References: <227230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227230#issuecomment-1713462072
X-GitHub-Login: LateNightIceCream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For clueless people like me, I finally worked around it like @lfdominguez-servinfo, using a similar `pip-shell.nix`
```nix
{ pkgs ? import <nixpkgs> {} }:
(pkgs.buildFHSUserEnv {
  name = "pipzone";
  targetPkgs = pkgs: (with pkgs; [
    python310
    python310Packages.pip
    python310Packages.virtualenv
  ]);

  extraInstallCommands="pip install -U platformio";

  runScript = "bash";
}).env
```
Then calling these commands to enter the virtual environment (as is described [here](https://nixos.wiki/wiki/Python#Python_virtual_environment))
```bash
nix-shell pip-shell.nix
virtualenv venv
source venv/bin/activate
```
