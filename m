From: "lfdominguez-servinfo" <lfdominguez-servinfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Platformio does not work with esp-idf feature
Date: Mon, 24 Apr 2023 13:37:08 +0000
Message-ID: <227230.c1520177708@nixpkgs.nixlore.dev>
In-Reply-To: <227230@nixpkgs.nixlore.dev>
References: <227230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227230#issuecomment-1520177708
X-GitHub-Login: lfdominguez-servinfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workaround is use a venv inside a FHS:
```nix
{ pkgs ? import <nixpkgs> {} }:
(pkgs.buildFHSUserEnv {
  name = "pipzone";
  targetPkgs = pkgs: (with pkgs; [
    python310
    python310Packages.pip
    python310Packages.virtualenv
  ]);
  runScript = "fish";
}).env
```
