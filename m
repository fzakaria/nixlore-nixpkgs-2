From: "guija" <guija@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-cdk: Can not initialize project
Date: Sun, 27 Apr 2025 20:05:27 +0000
Message-ID: <236151.c2833619357@nixpkgs.nixlore.dev>
In-Reply-To: <236151@nixpkgs.nixlore.dev>
References: <236151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236151#issuecomment-2833619357
X-GitHub-Login: guija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue still with NixOS 24.11.716947.26d499fc9f1d (Vicuna).
I use devenv and this is my config:

```
{ pkgs, lib, config, inputs, ... }:

{
  cachix.enable = false;
  dotenv.disableHint = true;

  # https://devenv.sh/packages/
  packages = [
    pkgs.git
    pkgs.nodejs_20
    pkgs.nodePackages."aws-cdk"
  ];

  enterShell = ''
    echo Entering NPM specific shell. Tools:
    echo "npm version:"
    echo npm --version
  '';
}

```
