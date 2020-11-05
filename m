From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.15.0 -> 5.15.1
Date: Thu, 05 Nov 2020 21:14:01 +0000
Message-ID: <102216.c722648858@nixpkgs.nixlore.dev>
In-Reply-To: <102216@nixpkgs.nixlore.dev>
References: <102216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102216#issuecomment-722648858
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this one doesn’t #98009. Am I testing this correctly? It took a while before everything compiles.

![2020-11-05 21-39-32](https://user-images.githubusercontent.com/799353/98288436-853c6e00-1faf-11eb-9ab1-efd576d91792.png)
``` sh
nix-shell -E 'let pkgs=import (fetchTarball {url="https://github.com/NixOS/nixpkgs/archive/5856b4c99356e63119daa14f01626891b03af539.tar.gz";}) {}; in pkgs.mkShell {buildInputs = [pkgs.vlc];}' --run vlc
```

![2020-11-05 22-42-14](https://user-images.githubusercontent.com/799353/98296997-6e504880-1fbc-11eb-87e1-393500b0d932.png)
``` sh
nix-shell -E 'let pkgs=import (fetchTarball {url="https://github.com/NixOS/nixpkgs/archive/5856b4c99356e63119daa14f01626891b03af539.tar.gz";}) {}; in pkgs.mkShell {buildInputs = [pkgs.audacious pkgs.vlc];}' --run audacious
```
