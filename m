From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Sun, 03 Sep 2023 22:50:47 +0000
Message-ID: <246115.rc1314328637@nixpkgs.nixlore.dev>
In-Reply-To: <246115@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1314328637
X-GitHub-Login: roberth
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

What's the expected value?

This tester will be useful: https://nixos.org/manual/nixpkgs/stable/#tester-equalContents

You can compare it to an actual "hardcoded" `comprehensive.cfg` file. It might need an update if the library changes superficially its output, but that's ok. It's good to at least observe such changes.
