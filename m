From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: 0.4 -> 0.5
Date: Wed, 01 Jul 2020 21:58:17 +0000
Message-ID: <91403.rc448637808@nixpkgs.nixlore.dev>
In-Reply-To: <91403.rc445249867@nixpkgs.nixlore.dev>
References: <91403@nixpkgs.nixlore.dev> <91403.rc445249867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91403#discussion_r448637808
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -20,7 +25,14 @@ stdenv.mkDerivation rec {
>      "MODPDIR=${placeholder ''out''}/lib/modprobe.d"
>      "SYSDDIR=${placeholder ''out''}/lib/systemd/system"

Looks like the rules files aren't getting loaded correctly at the moment, mt76x2u grabs the dongle before xow can. Do the paths to them need to be specified in some option in the nixos module file? It was working before though, and I don't see any relevant-looking option in the [browser](https://nixos.org/nixos/options.html).
