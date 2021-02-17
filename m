From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblinear: fix cross compile
Date: Wed, 17 Feb 2021 12:07:13 +0000
Message-ID: <113394.c780512720@nixpkgs.nixlore.dev>
In-Reply-To: <113394@nixpkgs.nixlore.dev>
References: <113394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113394#issuecomment-780512720
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113394` at 2cdb8586 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- crowbar <https://gist.github.com/ac98b8081e1232672dcd5adf4f6b8b1c>
- gnome3.gnome-nettool <https://gist.github.com/535a3c1fd5ec4570fc33b4f49e568f8c>
- liblinear <https://gist.github.com/81451ab0999280dda7e0f4fff7795c6e>
- nmap <https://gist.github.com/0f0dec26878d0517f498453fe85d68ac>
- nmap-graphical <https://gist.github.com/20ddb18b3d715df07a153ac4d54af611>
- rmount <https://gist.github.com/18f1c0accb6e0f609c1c40e18431812d>
- rustscan <https://gist.github.com/8691533e3dbf019e86c80781bc88319e>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/liblinear/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
