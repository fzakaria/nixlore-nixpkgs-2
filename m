From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Data module imports
Date: Sun, 30 Aug 2020 20:55:13 +0000
Message-ID: <96641.c683469490@nixpkgs.nixlore.dev>
In-Reply-To: <96641@nixpkgs.nixlore.dev>
References: <96641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96641#issuecomment-683469490
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like the idea of adding such implicit behavior. How about an explicit usage like this instead:
```nix
{ lib, ... }: {
  imports = [
    (lib.modules.fromJSON ./path/to.json)
  ];
}
```

Which would be implemented like
```nix
{
  fromJSON = file: {
    _file = file;
    config = importJSON file;
  };
}
```
