From: "leifhelm" <leifhelm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: isl_0_20
Date: Thu, 20 Apr 2023 22:21:29 +0000
Message-ID: <226578.c1517015503@nixpkgs.nixlore.dev>
In-Reply-To: <226578@nixpkgs.nixlore.dev>
References: <226578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226578#issuecomment-1517015503
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or with qemu
```nix 
{
      boot.binfmt.emulatedSystems = [ "riscv64-linux" ];
}
```
```sh
nix build .#legacyPackages.riscv64-linux.isl
```
It got past the first isl-0.20.0, where it failed previously. Got a build error in coreutils now ([log](https://gist.github.com/leifhelm/e0ae4df3f70580650239072eb70ea6fb)).
