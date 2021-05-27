From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Thu, 27 May 2021 19:13:48 +0000
Message-ID: <124181.rc640899213@nixpkgs.nixlore.dev>
In-Reply-To: <124181.rc640521941@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.rc640521941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r640899213
X-GitHub-Login: lasandell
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

I wasn't able to get that to work. You may just have to scrap the `sdrplaySupport` flag and force the user to list everything they want in `extraPackages` like @markuskowa says. Or maybe you could have a `soapysdr-with-sdrplay`  (or `soapysdr-with-unfree-plugins`) entry in `all-packages.nix` that included all the default packages plus `soapysdrplay`. There might be a more elegant solution but I'm not able to come up with anything right now.
