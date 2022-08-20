From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval of nixpkgs fails (flakes)
Date: Sat, 20 Aug 2022 18:14:33 +0000
Message-ID: <97176.c1221379585@nixpkgs.nixlore.dev>
In-Reply-To: <97176@nixpkgs.nixlore.dev>
References: <97176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97176#issuecomment-1221379585
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I arrived here because I tried to get the `.drv` file using flakes, if that's the case this issue might be helpful: https://github.com/NixOS/nix/issues/3908

to summarise (as of August 2022 and nix 2.8.1):

- `nix eval flake#pkg` will fail like described above, with an error in boot.nix
- `nix eval --raw flake#pkg` will print the derivation output path, not the drv file
- `nix eval --raw foo#bar.drvPath` will print the path of the drv file, [but it's not guaranteed to stay](https://github.com/NixOS/nix/issues/3908#issuecomment-717723809)
- `nix show-derivation flake#pkg` will print a lot of information, including the derivation path
- `nix path-info --derivation flake#pkgs` will print exactly the path of the drv file

Also, definitely related to https://github.com/NixOS/nix/issues/5731
