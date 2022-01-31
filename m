From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Mon, 31 Jan 2022 20:36:41 +0000
Message-ID: <147557.c1026186026@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-1026186026
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos Regarding reusing `commandLineArgs`, I was mostly just imagining something like this:
```nix
let commandLineArgs =
  "${commandLineArgs} \${NIXOS_OZONE_WL:+\${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}";
```
(i.e. not changing `commandLineArgs` at its origin, but creating a longer string locally)

(not sure about the escaping syntax, but at least if it was always done in Nix, it should be possible to remain consistent and avoid weird shell escaping syntax)
