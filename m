From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Sat, 24 Dec 2022 12:03:56 +0000
Message-ID: <108984.c1364518865@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1364518865
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still not working 😔
```bash
% nix run github:NixOS/nixpkgs/nixpkgs-unstable#darwin.builder
error: a 'aarch64-linux' with features {} is required to build '/nix/store/6i2m765ifgzihprpzix5f5ghghpi2sk3-install-credentials.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
% nix build --dry-run github:NixOS/nixpkgs/nixpkgs-unstable#darwin.builder
these 2 derivations will be built:
  /nix/store/6i2m765ifgzihprpzix5f5ghghpi2sk3-install-credentials.drv
  /nix/store/yl0r0qgdrx50ymbrwi66wpxf4krwkrxy-create-builder.drv
these 223 paths will be fetched (220.65 MiB download, 983.89 MiB unpacked):
<..................>
```
Interesting. https://hydra.nixos.org/build/202864391#tabs-buildinputs
`nix build /nix/store/920lc5kg8sshjdf54rbdpi9yn2c884mc-create-builder && ./result/bin/create-builder` is working, but `nix run github:NixOS/nixpkgs/705e2261b4c624ea282186a7f48f4101de7a563f#darwin.builder` isn't.
