From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiltfive: init at 1.3.2
Date: Wed, 14 Jun 2023 01:42:56 +0000
Message-ID: <236695.rc1228876832@nixpkgs.nixlore.dev>
In-Reply-To: <236695.rc1225991542@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev> <236695.rc1225991542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695#discussion_r1228876832
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tiltfive.nix b/nixos/modules/hardware/tiltfive.nix
> @@ -0,0 +1,93 @@
> +{ pkgs, lib, config, ... }:
> +
> +with lib;

`with` is an anti-pattern too ingrained in old code. Indeed I am cleaning up this mess, and it is hard as hell.

> Why is this with lib; a problem?

1. `with` works in a similar manner of `#include <>` from C language, bringing to the scope of your code a whole bunch of things you are not using. This is not so harmful in Nix because it uses lazy evaluation, however it can be a pain for static analysis, and can be worse if you accidentally invokes a functionality from it.
2. `with` works in unexpected ways when used more than once.
3. its scoping rules are obscure: https://github.com/NixOS/nix/issues/490

>  Should I use lib.mkXXX explicitly?

Yes.

Another less verbose alternative is to substitute from `with lib;` to `inherit (lib) mkXXX mkXXY mkXXZ . . .;`

(Usually @SuperSandro2000 prefers the explicit `lib.` usage, but I have no strong opinions between the options above.)
