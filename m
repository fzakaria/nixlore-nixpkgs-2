From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sat, 25 Sep 2021 00:54:17 +0000
Message-ID: <107056.rc715966445@nixpkgs.nixlore.dev>
In-Reply-To: <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r715966445
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,167 @@
> [...]
> +      lib.optionalString (!stdenv.isx86_64)
> +        "|test_byte_conversion.pro|test_bytscl.pro|test_call_external.pro"
> +    }'")
> +  '';
> +
> +  passthru.hdf4-custom = hdf4-custom;
> +  passthru.hdf5-custom = hdf5-custom;
> +  passthru.plplot-with-drivers = plplot-with-drivers;

```suggestion
  passthru = {
     inherit  hdf4-custom hdf5-custom plplot-with-drivers;
  };
```
