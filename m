From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python unstable 2022-01-13
Date: Sun, 23 Jan 2022 10:44:42 +0000
Message-ID: <154969.c1019457656@nixpkgs.nixlore.dev>
In-Reply-To: <154969@nixpkgs.nixlore.dev>
References: <154969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154969#issuecomment-1019457656
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisec says c84b744d79a8c9fd8a844cbe9f4f9661549ed562 `python3Packages.pyparsing: 2.4.7 -> 3.0.6` broke `spice` build:

```
$ nix build -f. spice -L
...
spice> spice-common| Message: Checking for python module six
spice> spice-common| Message: Checking for python module pyparsing
spice> subprojects/spice-common/meson.build:137:8: ERROR: Problem encountered: Python module pyparsing not found
spice> A full log can be found at /build/spice-0.15.0/build/meson-logs/meson-log.txt
```
