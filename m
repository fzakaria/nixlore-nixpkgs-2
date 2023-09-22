From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwayland: 23.2.0 -> 23.2.1
Date: Fri, 22 Sep 2023 14:07:24 +0000
Message-ID: <256572.rc1334432959@nixpkgs.nixlore.dev>
In-Reply-To: <256572.rc1334252943@nixpkgs.nixlore.dev>
References: <256572@nixpkgs.nixlore.dev> <256572.rc1334252943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256572#discussion_r1334432959
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
> @@ -104,6 +105,12 @@ stdenv.mkDerivation rec {
>      (lib.mesonBool "libunwind" (libunwind != null))

Using null as in

```nix
{
. . .
, libABC ? null
. . .
}:

. . . if (libABC != null)  . . .
```

is a problematic anti-pattern. A recent example of problems with it:
https://github.com/NixOS/nixpkgs/pull/233301#issuecomment-1567661913

My personal recommendation is to use a Boolean guard, like `withLibABC`.
