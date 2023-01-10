From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lens: 5.5.3 -> 6.3.0
Date: Tue, 10 Jan 2023 20:07:43 +0000
Message-ID: <209958.r1242891604@nixpkgs.nixlore.dev>
In-Reply-To: <209958@nixpkgs.nixlore.dev>
References: <209958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209958#pullrequestreview-1242891604
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you wrap the output bin with:
```sh
  wrapProgram $out/bin/lens \
    --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
```
Then it'll make it work natively on wayland too. Otherwise it seems to build and start (I don't use this though and it seems to be asking for some sort of activation key?)

Result of `nixpkgs-review pr 209958` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- lens
