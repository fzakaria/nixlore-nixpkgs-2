From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor module is missing all client bridges functionality (can't use private bridges from tor project)
Date: Sat, 08 Jan 2022 23:14:26 +0000
Message-ID: <153921.c1008176670@nixpkgs.nixlore.dev>
In-Reply-To: <153921@nixpkgs.nixlore.dev>
References: <153921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153921#issuecomment-1008176670
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way for me to set custom config fow now

@Fedcomp, sure, `services/security/tor.nix` follows [RFC0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-1-structural-settings-instead-of-stringly-extraconfig) and uses [Freeform modules](https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules), so you should be able to set the custom options you want in `services.tor.settings` as you would do for explicitly typed options, this [is suggested by the migration instruction given when using extraConfig](https://github.com/NixOS/nixpkgs/blob/a7ecde854aee5c4c7cd6177f54a99d2c1ff28a31/nixos/modules/services/security/tor.nix#L207), but I agree this may not be obvious for newcomers as it is currently written.
Of course making a PR for typing more precisely the missing options would be welcome too :)
