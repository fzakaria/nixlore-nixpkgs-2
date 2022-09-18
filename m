From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `SDL_mixer` runtime closure pulls in `-dev` packages into games closures
Date: Sun, 18 Sep 2022 11:32:50 +0000
Message-ID: <191770.c1250250567@nixpkgs.nixlore.dev>
In-Reply-To: <191770@nixpkgs.nixlore.dev>
References: <191770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191770#issuecomment-1250250567
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `xorgproto` (should be a headers-only package) is retained by `SDL2`:

```
$ nix-store --query --graph $(nix-build -A fheroes2) | fgrep xorgproto
"n4lkr36d9fdbk4mkz211lkb4bbr8rzds-xorgproto-2021.5" -> "jr0xb35lkzz07qigczbdzq1kpflhq18y-SDL2-2.0.22" [color = "blue"];
"n4lkr36d9fdbk4mkz211lkb4bbr8rzds-xorgproto-2021.5" -> "77j3xrnzjcjsjlzs9rlzchjlj15j4053-SDL2-2.0.22" [color = "green"];
"n4lkr36d9fdbk4mkz211lkb4bbr8rzds-xorgproto-2021.5" [label = "xorgproto-2021.5", shape = box, style = filled, fillcolor = "#ff0000"];
```

Fun fact: it's a `RUNPATH` that points to non-existent `${xorgproto}/lib` directory. For some reason `patchelf` did not clean it up.

UPDATE. It's because `xorgproto is listed as a library to be explicitly added to `RUNPATH`: https://github.com/NixOS/nixpkgs/blob/47c3a3e4407c765abcf891ef760a28b6661429f7/pkgs/development/libraries/SDL2/default.nix#L95-L99. /cc @cpages
