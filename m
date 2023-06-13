From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 10:35:33 +0000
Message-ID: <234615.rc1227911285@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227440179@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227440179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227911285
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> +      val.keyfiles
> +    ];
> +  });
> +
> +  # Generate Dconf profile
> +  mkDconfProfile = name: value: pkgs.writeTextDir "etc/dconf/profile/${name}" (
> +    if lib.isDerivation value || lib.isPath value then
> +      lib.readFile value

I do not think it makes much of a difference. Mainly, when the link target is a derivation, it will end up in the output closure. This might be annoying when the package is large and nothing other than the dconf stuff is used from it but I do not think this will happen in real use cases.
