From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] home-assistant: 2022.3.8 -> 2022.4.0
Date: Thu, 07 Apr 2022 01:35:03 +0000
Message-ID: <167560.c1090987428@nixpkgs.nixlore.dev>
In-Reply-To: <167560@nixpkgs.nixlore.dev>
References: <167560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167560#issuecomment-1090987428
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parsing them should be fairly easy, 

Querying for the existence maybe like so?

```
❯ nix-instantiate -A python3.pkgs.volvooncall.extras-require.console
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/8v4p2fi5xkr45shqq6z8j4l4hz0w16i7-python3.9-certifi-2021.10.08.drv
/nix/store/6yqwsps7mc4fz0y7i3c71m6zgny9snbb-python3.9-docopt-0.6.2.drv
/nix/store/4k5jbzwywb9wn422ydni6zwx67qfj1dx-python3.9-geopy-2.2.0.drv
❯ nix-instantiate -A python3.pkgs.volvooncall.extras-require.foo
error: attribute 'foo' in selection path 'python3.pkgs.volvooncall.extras-require.foo' not found
```

EIther way, not a today job, since we'd need to update quite a number of packages.
