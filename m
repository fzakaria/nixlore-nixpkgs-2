From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `SDL_mixer` runtime closure pulls in `-dev` packages into games closures
Date: Sun, 18 Sep 2022 10:06:35 +0000
Message-ID: <191770.c1250235203@nixpkgs.nixlore.dev>
In-Reply-To: <191770@nixpkgs.nixlore.dev>
References: <191770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191770#issuecomment-1250235203
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `openssl.dev` gets leaked via `libfido2`: https://github.com/NixOS/nixpkgs/pull/191775

```
$ nix-store --query --graph $(nix-build -A fheroes2) |& fgrep openssl-3.0.5-dev
"gd8xbg6y246ri68pz4qkwdczydwm6liq-openssl-3.0.5-dev" -> "b4rrfgjgjkrxqwx06davr3pqvlrp40aa-libfido2-1.11.0" [color = "magenta"];
"gd8xbg6y246ri68pz4qkwdczydwm6liq-openssl-3.0.5-dev" [label = "openssl-3.0.5-dev", shape = box, style = filled, fillcolor = "#ff0000"];
"5nh3xmnx2lybwzl3p328q7b9rfh1ssyb-openssl-3.0.5" -> "gd8xbg6y246ri68pz4qkwdczydwm6liq-openssl-3.0.5-dev" [color = "burlywood"];
"mwkfjcx81j453lf3l670nxyfj210fz7h-openssl-3.0.5-bin" -> "gd8xbg6y246ri68pz4qkwdczydwm6liq-openssl-3.0.5-dev" [color = "black"];
```
