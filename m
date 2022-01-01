From: "Ferdi265" <Ferdi265@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-mirror: 0.5.0 -> 0.8.0
Date: Sat, 01 Jan 2022 01:42:05 +0000
Message-ID: <152999.c1003482184@nixpkgs.nixlore.dev>
In-Reply-To: <152999@nixpkgs.nixlore.dev>
References: <152999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152999#issuecomment-1003482184
X-GitHub-Login: Ferdi265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, developer of `wl-mirror` here.

v0.8.0 installs a second script (`wl-present`, an example usage of `wl-mirror`'s new `--stream` option) by default that also depends on other packages. As it is currently this will probably install that new script, and using the new script won't work.

I recommend updating to v0.8.1, which defaults installing the new script to OFF, or providing `-DINSTALL_EXAMPLE_SCRIPTS=OFF` to CMake.

If the added script is desired (at least I find it very convenient), then those dependencies should probably be accounted for somehow. I don't have experience with Nix, so I don't know how optional dependencies are done here.

The new dependencies for `wl-present` are: `bash`, `pipectl` (a new project of mine), `slurp`, and either `rofi` or `dmenu`
