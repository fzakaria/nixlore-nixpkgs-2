From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: broken adwaita-dark for Qt apps
Date: Mon, 12 Sep 2022 18:15:31 +0000
Message-ID: <146837.c1244119771@nixpkgs.nixlore.dev>
In-Reply-To: <146837@nixpkgs.nixlore.dev>
References: <146837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146837#issuecomment-1244119771
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@McSinyx hm... You know what, I can reproduce it anymore. I remember it was the case recently when I took `nheko` from unstable and made some overrides, the system theme was light while it should be dark. But now if I run either
``` sh
nix-shell -E 'with import <nixos-unstable> {}; mkShell {buildInputs=[nheko];}' --run nheko
```
or
``` sh
nix-shell -E 'with import <nixos-unstable> {}; mkShell {buildInputs=[audacious];}' --run audacious
```
Both are dark :shrug: So I guess this issue can be closed as resolved?
