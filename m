From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Fri, 28 May 2021 13:31:30 +0000
Message-ID: <124181.rc641551318@nixpkgs.nixlore.dev>
In-Reply-To: <124181.rc640521941@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.rc640521941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r641551318
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17896,18 +17898,21 @@ in
> [...]
> -      soapyremote
> -      soapyrtlsdr
> -      soapyuhd
> -    ];
> -  };
> +  soapysdrplay = callPackage ../applications/radio/soapysdrplay { };
> +
> +  soapysdr-with-plugins = makeOverridable ({ sdrplaySupport ? false }:

Thanks for giving it a try too.
I would then indeed just scrap the idea of having this `sdrplaySupport` flag. I updated the implementation accordingly and changed documentation on the sdrplayApi module to suggest an override of the `extraPackages` argument.
