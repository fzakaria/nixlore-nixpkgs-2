From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-geoip: init at 202112090029
Date: Sun, 28 Nov 2021 04:31:22 +0000
Message-ID: <147010.c980838334@nixpkgs.nixlore.dev>
In-Reply-To: <147010@nixpkgs.nixlore.dev>
References: <147010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147010#issuecomment-980838334
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason for a separate package is that those assets are usable outside the context of v2ray (as in other proxy clients), and the current expressions makes it hard to do so.

Agreed. Without this package a hack is needed to access those assets:

```nix
let assets = (pkgs.runCommandLocal "v2ray-assets" {} ''
      mkdir -p $out/share
      ln -s `[[ "${pkgs.v2ray.drvAttrs.buildCommand}" =~ V2RAY_LOCATION_ASSET( ([[:alnum:]]|[/-])+) ]] && echo ''${BASH_REMATCH[1]}` $out/share/v2ray
'')
```
