From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sat, 25 Sep 2021 17:07:13 +0000
Message-ID: <107056.rc716072065@nixpkgs.nixlore.dev>
In-Reply-To: <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r716072065
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +  # https://github.com/gnudatalanguage/gdl/issues/1079
> +  # https://github.com/gnudatalanguage/gdl/issues/460
> +  preCheck = ''
> +    checkFlagsArray+=("ARGS=-E 'test_tic_toc.pro|test_byte_conversion.pro|test_bytscl.pro|test_call_external.pro'")
> +  '';
> +
> +  passthru = {
> +     inherit  hdf4-custom hdf5-custom plplot-with-drivers;

I'd use:

```suggestion
     hdf4 = hdf4-custom;
     hdf5 = hdf5-custom;
     plplot = plplot-with-drivers;
```

This way derivations that depend on this package, will be able to `inherit (gnudatalanguage) hdf5 hdf4 plplot;`.
