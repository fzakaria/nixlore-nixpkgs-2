From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: fix cross-compiling by using buildPackages for build-time lndir
Date: Thu, 21 Oct 2021 02:30:19 +0000
Message-ID: <142273.c948199309@nixpkgs.nixlore.dev>
In-Reply-To: <142273@nixpkgs.nixlore.dev>
References: <142273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142273#issuecomment-948199309
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Added another commit for `systemd-lib` to also use `pkgs.buildPackages.xorg.lndir` instead of `pkgs.xorg.lndir` in a `runCommand`.

Testing looks like:
```bash
nix -L build .#nixosConfigurations.${host}.config.environment.etc.'"systemd/system"'.source
```
