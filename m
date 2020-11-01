From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: add flavor metadata
Date: Sun, 01 Nov 2020 19:50:09 +0000
Message-ID: <102005.c720141708@nixpkgs.nixlore.dev>
In-Reply-To: <102005@nixpkgs.nixlore.dev>
References: <102005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102005#issuecomment-720141708
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might have broken `linuxManualConfig`. We were using it like this, which doesn't work anymore now:
```
(pkgs.linuxPackagesFor (pkgs.linuxManualConfig {
    inherit (pkgs) stdenv;
    inherit version;
    src = /some-kernel/src;
    allowImportFromDerivation = false;
    configfile = ./some-kernel.config;
    config = ./that-same-kernel.config-as.nix;
  }));
```
