From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `nixos-rebuild` when cross building flakes
Date: Sat, 02 Apr 2022 09:25:28 +0000
Message-ID: <166502.c1086599892@nixpkgs.nixlore.dev>
In-Reply-To: <166502@nixpkgs.nixlore.dev>
References: <166502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166502#issuecomment-1086599892
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if we want to reexec only when target and host platforms are the same, perhaps something like this can be used:
```sh
targetSystem=$(runCmd nix eval "$flake#$flakeAttr.pkgs.system")
if [[ $(nix show-config | sed -ne '/^system = / s///p') = ${targetSystem//\"/} ]]; then
    # ...
fi
```
