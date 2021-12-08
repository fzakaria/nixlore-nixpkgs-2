From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradioPackages.grnet: init for gr 3.8, 3.9
Date: Wed, 08 Dec 2021 04:35:38 +0000
Message-ID: <147847.rc764542394@nixpkgs.nixlore.dev>
In-Reply-To: <147847.patch.5bd4d4ac45c1@nixpkgs.nixlore.dev>
References: <147847@nixpkgs.nixlore.dev> <147847.patch.5bd4d4ac45c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147847#discussion_r764542394
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/grnet/default.nix b/pkgs/development/gnuradio-modules/grnet/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +}:
> +
> +let
> +  version = {
> +    "3.7" = "beb1cd75d006a982c0a9536e923800c5a0575451";
> +    "3.8" = "b02016043b67a15f27134a4f0b0d43f5d1b9ed6d";
> +    "3.9" = "e6dfd140cfda715de9bcef4c1116fcacfeb0c606";
> +  }.${gnuradio.versionAttr.major};

```suggestion
  # Each GR major version requires us to pull a specific git revision of the repository
  version = {
    "3.7" = {
      # Last git revision from the `maint-3.7` branch:
      # https://github.com/ghostop14/gr-grnet/tree/maint-3.7
      name = "unstable-FILL_IN_DATE";
      gitHash = "beb1cd75d006a982c0a9536e923800c5a0575451";
    };
    "3.8" = {
      # Last git revision from the `maint-3.8` branch:
      # https://github.com/ghostop14/gr-grnet/tree/maint-3.8
      name = "unstable-FILL_IN_DATE";
      gitHash = "b02016043b67a15f27134a4f0b0d43f5d1b9ed6d";
    };
    "3.9" = {
      # This revision is taken from the `master` branch.
      name = "unstable-FILL_IN_DATE";
      gitHash = "e6dfd140cfda715de9bcef4c1116fcacfeb0c606";
    };
  }.${gnuradio.versionAttr.major};
```
