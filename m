From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft for overlays using flake.nix `outputs.flakeModule`
Date: Sat, 01 Apr 2023 02:42:26 +0000
Message-ID: <222155.c1492803594@nixpkgs.nixlore.dev>
In-Reply-To: <222155@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155#issuecomment-1492803594
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have gone ahead and bypassed `impure.nix`. There seems to be a bug with optional arguments in functions that are passed through a module option. This introduces the `nixpkgs.mkPkgsFromArgs` which does not support the legacy `system` argument, but by default will use `builtins.currentSystem`, which I don't know the behaviour of and/or plans for. Thanks in advance. This module is being used by [clojix](https://github.com/sajban/clojix).
