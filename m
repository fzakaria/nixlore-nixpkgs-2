From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add support for disabling plugins
Date: Thu, 18 Feb 2021 12:46:16 +0000
Message-ID: <112493.rc578388561@nixpkgs.nixlore.dev>
In-Reply-To: <112493.patch.fe109b7b2998@nixpkgs.nixlore.dev>
References: <112493@nixpkgs.nixlore.dev> <112493.patch.fe109b7b2998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112493#discussion_r578388561
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
> @@ -38,88 +65,81 @@ in {
> [...]
> -      bluetooth = {
> +      bluetooth =
> +        let
> +          # `man bluetoothd` will refer to main.conf in the nix store but bluez
> +          # will in fact load the configuration file at /etc/bluetooth/main.conf
> +          # so force it here to avoid any ambiguity and things suddenly breaking
> +          # if/when the bluez derivation is changed.
> +          args = [ "-f /etc/bluetooth/main.conf" ]

@peterhoeg I believe this should be:
```suggestion
          args = [ "-f" "/etc/bluetooth/main.conf" ]
```
for me `bluetooth.service` now fails with `Missing argument for -f`
