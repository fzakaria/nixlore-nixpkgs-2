From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Fri, 15 Sep 2023 23:15:17 +0000
Message-ID: <246115.rc1327854363@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1314328637@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1314328637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1327854363
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/libconfig/test/comprehensive.nix b/pkgs/pkgs-lib/formats/libconfig/test/comprehensive.nix
> @@ -0,0 +1,50 @@
> [...]
> +        (libconfig.lib.mkHex "0x1FC3")
> +        (libconfig.lib.mkOctal "0027")
> +        (libconfig.lib.mkFloat "1.2E-32")
> +      ];
> +    };
> +  };
> +in
> +  libconfig.generate "libconfig-test.cfg" expression

> given the test is already checking against the deserialised values

Currently, we check whether the reference implementation can parse the generated file, not the parsed values themselves.

[`javaProperties` also compares its values to an expected value](https://github.com/nixos/nixpkgs/tree/e56990880811a451abd32515698c712788be5720/pkgs/pkgs-lib/formats/java-properties/test/default.nix), and [so do these 'smaller'(?) formats](https://github.com/nixos/nixpkgs/blob/e56990880811a451abd32515698c712788be5720/pkgs/pkgs-lib/tests/formats.nix#L36-L253).
