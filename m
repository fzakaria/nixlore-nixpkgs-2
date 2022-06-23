From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks: explicitly set 'configurePlatforms = [ ];'
Date: Thu, 23 Jun 2022 18:35:02 +0000
Message-ID: <178689.c1164741989@nixpkgs.nixlore.dev>
In-Reply-To: <178689@nixpkgs.nixlore.dev>
References: <178689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178689#issuecomment-1164741989
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a good question.

Generally presence of `./configure` implies autoconf-compatible script: options like `--prefix=` and `--sysconfdir=` (present in `luarocks`) and `--build=` / `--host=` / `--target=` (missing in `luarocks`). I would say it's relatively rare not to support these options, but it does happen (`ffmpeg` or `perl` are good examples). Thus sprinkling `configurePlatforms = [ ];` around does not seem to be widespread (so far).

Adding `--build=` / `--host=` / `--target=` should be fine. My only mild worry is that these options might be complete no-ops: `luarocks` seems to only install `.lua` and `.shell` files (but also runs a lua interpreter).
