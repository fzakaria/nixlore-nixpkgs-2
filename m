From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: explain where the "pkgs" comes from in a module
Date: Fri, 25 Dec 2020 23:20:19 +0000
Message-ID: <107601.c751299030@nixpkgs.nixlore.dev>
In-Reply-To: <107601@nixpkgs.nixlore.dev>
References: <107601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107601#issuecomment-751299030
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be precise, it comes from this module:

https://github.com/NixOS/nixpkgs/blob/8d6e8cc20c8ee08d61fe87c7ae1548e8fa436087/nixos/modules/misc/nixpkgs.nix#L228-L230

when not overridden here:

https://github.com/NixOS/nixpkgs/blob/8d6e8cc20c8ee08d61fe87c7ae1548e8fa436087/nixos/lib/eval-config.nix#L50

The former defaults to location relative to the module:

https://github.com/NixOS/nixpkgs/blob/8d6e8cc20c8ee08d61fe87c7ae1548e8fa436087/nixos/modules/misc/nixpkgs.nix#L58-L60

so it really depends on how the system is built by `nixos-rebuild`. It does indeed use `<nixpkgs/nixos>` by default:

https://github.com/NixOS/nixpkgs/blob/8d6e8cc20c8ee08d61fe87c7ae1548e8fa436087/nixos/modules/installer/tools/nixos-rebuild.sh#L433
