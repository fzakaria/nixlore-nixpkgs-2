From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: licenses.sspl cannot be used in allowlistedLicenses/blocklistedLicenses or shortName should link to lib.licenses atrrset
Date: Sun, 23 Jan 2022 11:55:42 +0000
Message-ID: <154031.c1019469016@nixpkgs.nixlore.dev>
In-Reply-To: <154031@nixpkgs.nixlore.dev>
References: <154031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154031#issuecomment-1019469016
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we even have this restriction in a first place?

https://github.com/NixOS/nixpkgs/blob/c4bb9084aa159f029ae9e35edb580d22f0ed5fdb/pkgs/stdenv/generic/check-meta.nix#L22-L27

I'm not sure what it solves.

And [documentation](https://nixos.org/manual/nixpkgs/stable/#sec-meta-license) is silent about side-effect of using in-place license which is that it is not usable in [`allowlistedLicenses`/`blocklistedLicenses`](https://nixos.org/manual/nixpkgs/stable/#sec-allow-unfree).

Tracing back to when it was introduced led me to [commit from 2015 with sole description "stdenv: take license parameter checks out of mkDerivation path"](https://github.com/NixOS/nixpkgs/commit/0feb19b6b498c7d494055c0c97fc38c052f595a3). But original code had no such restrictions:

https://github.com/NixOS/nixpkgs/blob/aca361fa4960b51e5bcdf13fc826ebdbcb534302/pkgs/stdenv/generic/default.nix#L91-L113

*(this is roughly what I expected when I tried to use `blocklistedLicenses`)*

Can we remove this restriction?  
This will allow to use licenses out of `nixpkgs` (my attempt to patch `lib.licenses` with overlay was no successful).
