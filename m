From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Tue, 15 Aug 2023 09:14:26 +0000
Message-ID: <248972.c1678637406@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1678637406
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. The packages build fine & can control my Kraken Z73 (after figuring out the correct order in which the different binaries need to be started), but I'm not sure this
```nix
rec {
  coolercontrold = rustPlatform.buildRustPackage { /*...*/ };
  coolercontrol-liqctld = python3.pkgs.buildPythonApplication { /*...*/ };
  coolercontrol-gui = python3.pkgs.buildPythonApplication { /*...*/ };
}
```
with just a single `callPackage` in `all-packages.nix` is the correct way of doing this. At the very least, the commit title isn't correct enough for the rebuild tags, OfBorg or `nixpkgs-review` to detect any added packages.
