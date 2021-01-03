From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 03 Jan 2021 21:16:15 +0000
Message-ID: <100655.c753677397@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-753677397
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To work around this problem apply this diff to `~/.steam/steam/steamapps/common/SteamLinuxRuntime_soldier/_v2-entry-point`:
```diff
   #!/usr/bin/env bash

  +shift 4 
  +exec "${@}"
  +
   set -eu
   me="$(readlink -f "$0")"
   here="${me%/*}"
```
