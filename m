From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Thu, 27 May 2021 13:31:50 +0000
Message-ID: <124181.rc640626604@nixpkgs.nixlore.dev>
In-Reply-To: <124181.rc640521941@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.rc640521941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r640626604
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

Only problem with that is you have to list out all the default packages if you still want them. I think there might be a way to make it work correctly with `makeOverridable` - I'll try to look into that later today.
