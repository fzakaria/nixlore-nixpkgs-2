From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptomator: Cannot mount vault as FUSE volume
Date: Fri, 03 Nov 2023 19:40:09 +0000
Message-ID: <256886.c1793000494@nixpkgs.nixlore.dev>
In-Reply-To: <256886@nixpkgs.nixlore.dev>
References: <256886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256886#issuecomment-1793000494
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For overlays, I simply copy the nix files and doing the following overlay:
```nix
final: prev:

let
  inherit (final) callPackage;
in
{
  cryptomator = callPackage ./cryptomator {};
}
```

This is quite crude, and there is probably a better way to do it, but it at least avoids any weird errors like the one you are having.
