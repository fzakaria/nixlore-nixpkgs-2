From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.dockerTools: missing /tmp
Date: Tue, 29 Oct 2024 09:35:22 +0000
Message-ID: <257172.c2443703715@nixpkgs.nixlore.dev>
In-Reply-To: <257172@nixpkgs.nixlore.dev>
References: <257172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257172#issuecomment-2443703715
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK `buildLayeredImage` uses `streamLayerredImage` internally (it even exposes `passthru.stream`), so that is quite strange... I don't have a clue as to why that happens, sorry!

I personally use the following snippet and it works for both ways of constructing an image, maybe it is helpful for you too:

```nix
dockerTools.buildLayeredImage {
  contents = [...];
  extraCommands = ''
    mkdir -m 1777 tmp
  '';
}
```
