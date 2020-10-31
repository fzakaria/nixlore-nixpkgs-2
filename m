From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Sat, 31 Oct 2020 13:06:50 +0000
Message-ID: <99004.c719931378@nixpkgs.nixlore.dev>
In-Reply-To: <99004@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#issuecomment-719931378
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sharing `meta` seems like it'll mess up with iosevka-bin's update script, as it locates the file to update with

https://github.com/NixOS/nixpkgs/blob/f28c4a120f5cacdad318782ccdd5b3599cea7e65/pkgs/data/fonts/iosevka/update.sh#L16

and what I get when doing `meta = iosevka.meta // ...` is

```
nix-repl> iosevka-bin.meta.position
"/home/aasg/nix/nixpkgs/iosevka/pkgs/data/fonts/iosevka/default.nix:98"
```

@deviant is there a problem if I replace that line with the following, or similar (I see you also write to variants.nix further down)?

```sh
file=$(dirname "${BASH_SOURCE[0]}")/bin.nix
```
