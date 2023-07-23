From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] setup-hooks/strip: print strip stderr if command fails
Date: Sun, 23 Jul 2023 08:03:51 +0000
Message-ID: <244400.c1646774584@nixpkgs.nixlore.dev>
In-Reply-To: <244400@nixpkgs.nixlore.dev>
References: <244400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244400#issuecomment-1646774584
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>    [ -z "$ranlibCmd" ] && echo "stripDirs: Ranlib command is empty" 1>&2 && exit 1

Looks like this broke macos `xnu` package building in `staging` (somewhere early in the bootstrap):

```
...
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
checking for references to /private/tmp/nix-build-xnu-3789.70.16.drv-0/ in /nix/store/xm41xjvqazqwxjlk38aispfprrc6xyri-xnu-3789.70.16...
stripDirs: Ranlib command is empty
```
