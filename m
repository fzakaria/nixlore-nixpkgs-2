From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] With lib is bad
Date: Wed, 10 May 2023 13:35:27 +0000
Message-ID: <229030.rc1189923217@nixpkgs.nixlore.dev>
In-Reply-To: <229030.rc1189895280@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev> <229030.rc1189895280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030#discussion_r1189923217
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/initrd-network-ssh/default.nix b/nixos/tests/initrd-network-ssh/default.nix
> @@ -37,12 +35,16 @@ import ../make-test-python.nix ({ lib, ... }:
> [...]
> +              "${toString
> +                (lib.head
> +                  (lib.splitString " "
> +                    (toString
> +                      (lib.elemAt
> +                        (lib.splitString "\n" config.networking.extraHosts)
> +                        2))))} "
> +              "${lib.readFile ./ssh_host_ed25519_key.pub}"

I will do this "now" (aka midnight - I'm far from my machine).
