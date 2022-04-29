From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/networkd: reimplement useDHCP in a sensible way
Date: Fri, 29 Apr 2022 12:00:41 +0000
Message-ID: <167327.rc861736712@nixpkgs.nixlore.dev>
In-Reply-To: <167327.patch.aa849e147859@nixpkgs.nixlore.dev>
References: <167327@nixpkgs.nixlore.dev> <167327.patch.aa849e147859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167327#discussion_r861736712
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -92,6 +86,40 @@ in
>              };
>            };
>          });
> +        networks."99-ethernet-default-dhcp" = lib.mkIf cfg.useDHCP {

This was actually placed in the wrong section: the `99-ethernet-default-dhcp.network` only gets added if `cfg.interfaces != {}` since it's in the `forEach`-expression of `cfg.interfaces`.

I fixed it in the mayflower fork in https://github.com/mayflower/nixpkgs/commit/6d68cdf6d96030e6f7e1a85c48eb57def29177fa
