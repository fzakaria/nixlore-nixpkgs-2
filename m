From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeek: 4.0.1 -> 4.0.2
Date: Thu, 03 Jun 2021 02:30:19 +0000
Message-ID: <125443.c853513358@nixpkgs.nixlore.dev>
In-Reply-To: <125443@nixpkgs.nixlore.dev>
References: <125443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125443#issuecomment-853513358
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125443` at 0734f44a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- zeek (python38Packages.zeek)
- python39Packages.zeek

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/ids/zeek/default.nix:32:3:
```
   |
32 |   buildInputs = [ openssl libpcap zlib curl libmaxminddb gperftools python3 swig ncurses ]
   |   ^
```
--------

Result of `nixpkgs-review pr 125443` at 0734f44a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- zeek (python38Packages.zeek)
- python39Packages.zeek
