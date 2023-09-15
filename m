From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Fri, 15 Sep 2023 20:32:35 +0000
Message-ID: <246115.rc1327763875@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1314328637@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1314328637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1327763875
X-GitHub-Login: rnhmjoj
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

It seems a bit superfluous to check the config text, given the test is already checking against the deserialised values.
This could also be added in a follow up PR, but it's not essential. Can we go on?
