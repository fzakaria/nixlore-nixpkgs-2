From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schismtracker: 20220506 -> 20230906
Date: Mon, 11 Sep 2023 10:14:58 +0000
Message-ID: <254476.c1713589917@nixpkgs.nixlore.dev>
In-Reply-To: <254476@nixpkgs.nixlore.dev>
References: <254476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254476#issuecomment-1713589917
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggested Darwin fix LGTM in principle, except `preConfigure` should use `substituteInPlace` instead of `sed`:
```nix
  # Our Darwin SDL2 doesn't have a SDL2main to link against
  preConfigure = lib.optionalString stdenv.isDarwin ''
    substituteInPlace configure.ac \
      --replace '-lSDL2main' '-lSDL2'
  '';
```
