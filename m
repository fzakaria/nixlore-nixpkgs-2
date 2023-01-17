From: "dylhack" <dylhack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mozillavpn doesn't connect
Date: Tue, 17 Jan 2023 18:22:40 +0000
Message-ID: <181648.c1385844302@nixpkgs.nixlore.dev>
In-Reply-To: <181648@nixpkgs.nixlore.dev>
References: <181648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181648#issuecomment-1385844302
X-GitHub-Login: dylhack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A temporary solution is to use [MozWire](https://github.com/NilsIrl/MozWire/) to generate wireguard configs, then using [wireguard-tools](https://search.nixos.org/packages?channel=22.11&show=wireguard-tools) to connect.  

```sh
MOZ_TOKEN=$(mozwire --print-token)
# Or what ever output you want (change -o)
mozwire --token $MOZ_TOK relay save -o ~/wireguard -n 0
wg-quick up ~/wireguard/(choose a conf file)
```
