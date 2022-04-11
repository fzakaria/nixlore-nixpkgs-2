From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popcorntime: init at 0.4.9
Date: Mon, 11 Apr 2022 16:36:58 +0000
Message-ID: <168121.c1095283261@nixpkgs.nixlore.dev>
In-Reply-To: <168121@nixpkgs.nixlore.dev>
References: <168121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168121#issuecomment-1095283261
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can probably package it in a much cleaner way with yarn2nix.

Sounds great, do you know how to use it? I tried to package it like this:

```
{ lib
, mkYarnPackage
, fetchFromGitHub }:

mkYarnPackage rec {
  pname = "popcorntime";
  version = "0.4.7";
  src = fetchFromGitHub {
    owner = "popcorn-official";
    repo = "popcorn-desktop";
    rev = "v${version}";
    sha256 = "sha256-Iz6wJPSQ5xcrPN43OTNOvpUS8sKCqKhx2FbGpLvjymU=";
  };
  packageJSON = ./package.json;
  yarnLock = ./yarn.lock;
  meta = with lib; {
    homepage = "https://github.com/popcorn-official/popcorn-desktop";
    description = "BitTorrent client that includes an integrated media player";
    maintainers = with maintainers; [ onny ];
    platforms = platforms.unix;
    license = licenses.gpl3Only;
  };
}
```

Somehow only the source gets copied into $out, it looks like it doesn't build anything.
