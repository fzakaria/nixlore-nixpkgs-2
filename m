From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam startup fails on missing `libpipewire-0.3.so.0` library
Date: Wed, 09 Jun 2021 11:53:38 +0000
Message-ID: <124308.c857630414@nixpkgs.nixlore.dev>
In-Reply-To: <124308@nixpkgs.nixlore.dev>
References: <124308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124308#issuecomment-857630414
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who are like me and install user software with `nix-env -f ~/install.nix -ir ".*" `, this workaround works, at /home/[username]/install.nix:
```
let pkgs = import <nixpkgs> {}; in
{ # possibly other packages...
  steam = pkgs.steam.override { extraLibraries = pkgs: [ pkgs.pipewire ]; };
 # possibly other packages...
}
```
