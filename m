From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make nixos-generate-config default to /mnt
Date: Mon, 01 Aug 2022 09:12:17 +0000
Message-ID: <184469.c1200933433@nixpkgs.nixlore.dev>
In-Reply-To: <184469@nixpkgs.nixlore.dev>
References: <184469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184469#issuecomment-1200933433
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-generate-config` [has](https://github.com/NixOS/nixpkgs/pull/161034) unnecessary check that will break user's scripts if we change the default.
```sh
$ nixos-generate-config --root /
/run/current-system/sw/bin/nixos-generate-config: no need to specify `/` with `--root`, it is the default
```
Also the fact that `nixos-generate-config --root /` doesn't work forces users to use just `nixos-generate-config` when they want `--root` to be `/` which also will break user's scripts if we change the default.
