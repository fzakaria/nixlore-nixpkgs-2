From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] haskell: update package set
Date: Wed, 19 May 2021 00:02:51 +0000
Message-ID: <122719.c843645111@nixpkgs.nixlore.dev>
In-Reply-To: <122719@nixpkgs.nixlore.dev>
References: <122719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122719#issuecomment-843645111
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -qaP --json -f /path/to/nixpkgs --arg config "{ allowAliases = false; overlays = []; }"` returns a seemlingly valid (visually) json but is followed by  
```
error: `stdenv.lib` is a deprecated alias for `lib`
(use '--show-trace' to show detailed location information)
}%                   
```
as well. I am on x86 but with nixExperimental. I've disabled the overlay so it's strange you can't reproduce.

EDIT: I've  created https://github.com/NixOS/nixpkgs/issues/123600 not to pollute this more.
