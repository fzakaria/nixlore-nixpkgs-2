From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: harmonize lua wrapping across nixpkgs
Date: Sat, 18 Jun 2022 19:34:39 +0000
Message-ID: <169229.c1159545834@nixpkgs.nixlore.dev>
In-Reply-To: <169229@nixpkgs.nixlore.dev>
References: <169229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169229#issuecomment-1159545834
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox that would be awesome ! https://discourse.nixos.org/t/using-lua-modules/19769 looks  simple
One should be able to create a shell containing
```
 lua = pkgs.lua5_3.withPackages(ps: with ps; [
      cjson
      http
    ]);
```
and require the package afterwards. As I explained in the discourse what I would do is to look at the wrapper and what its LUA_PATH value is. It should be wrong, then we need to cleanup the code as I had started in https://github.com/NixOS/nixpkgs/pull/177556 . You can DM me on matrix if you have questions.
