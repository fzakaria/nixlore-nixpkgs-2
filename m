From: "DanielSiepmann" <DanielSiepmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handbrake: Cannot load libnvidia-encode.so.1
Date: Fri, 12 Sep 2025 10:14:26 +0000
Message-ID: <244934.c3284681201@nixpkgs.nixlore.dev>
In-Reply-To: <244934@nixpkgs.nixlore.dev>
References: <244934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244934#issuecomment-3284681201
X-GitHub-Login: DanielSiepmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I combined the suggestions of this issue in one `shell.nix` file. I hope it helps others to get started fast.
```nix
{
  pkgs ? import <nixpkgs> { }
}:

let
  handbrake = pkgs.handbrake.overrideAttrs(old: {
    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
      pkgs.autoAddDriverRunpath
    ];
  });

in pkgs.mkShellNoCC {
  name = "Handbrake shell";
  buildInputs = [
    handbrake
    pkgs.libdvdcss
  ];
}
```
