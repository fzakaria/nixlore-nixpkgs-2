From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.7.0 -> 0.8.0
Date: Tue, 15 Jun 2021 11:51:29 +0000
Message-ID: <126059.c861433121@nixpkgs.nixlore.dev>
In-Reply-To: <126059@nixpkgs.nixlore.dev>
References: <126059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126059#issuecomment-861433121
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I just kicked the tyres, and it looks like there's at least two bugs, the bad version number detection and an unknown issue with `nix-prefetch`:

```
$ nix-update gup
( ... )
fetch https://github.com/timbertson/gup/releases.atom
Update 0.8.0 -> ersion-0.8.0 in /Users/tcuthbertson/Code/nix/nixpkgs/pkgs/development/tools/build-managers/gup/default.nix
$ nix-prefetch (import ./. (if (builtins.hasAttr "config" (builtins.functionArgs (import ./.))) then { config.checkMeta = false; } else { })).gup
error: Unsupported input type ''
```

..and `nix-prefetch --help` just says `No manual entry for nix-prefetch`

😞
