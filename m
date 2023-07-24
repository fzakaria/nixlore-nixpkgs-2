From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ubootOdroidN2: init
Date: Mon, 24 Jul 2023 21:49:01 +0000
Message-ID: <245100.rc1272792524@nixpkgs.nixlore.dev>
In-Reply-To: <245100.patch.75fa46719eb0@nixpkgs.nixlore.dev>
References: <245100@nixpkgs.nixlore.dev> <245100.patch.75fa46719eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245100#discussion_r1272792524
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -126,6 +126,48 @@ let
> [...]
> +      owner = "LibreELEC";
> +      repo = "amlogic-boot-fip";
> +      rev = "4369a138ca24c5ab932b8cbd1af4504570b709df";
> +      sha256 = "sha256-mGRUwdh3nW4gBwWIYHJGjzkezHxABwcwk/1gVRis7Tc=";
> +      meta.license = lib.licenses.unfreeRedistributableFirmware;
> +    };
> +  in
> +  assert stdenv.buildPlatform.system == "x86_64-linux"; # aml_encrypt_g12b is a x86_64 binary

Can you try using https://github.com/angerman/meson64-tools instead?

Hints here:

 - https://github.com/Tow-Boot/Tow-Boot/blob/79acaaba7f44f91c0e0e32cf9062f2cb443575e6/modules/hardware/amlogic/default.nix#L116-L158

Though, uh, https://github.com/angerman/meson64-tools/issues/2 cc @angerman (involved with NixOS and NixOS adjacent things, so I think it's not really that rude to CC here.)
