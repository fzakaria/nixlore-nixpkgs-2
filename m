From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Sat, 29 May 2021 16:39:33 +0000
Message-ID: <124181.rc641958530@nixpkgs.nixlore.dev>
In-Reply-To: <124181.rc640521941@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.rc640521941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r641958530
X-GitHub-Login: markuskowa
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

@lasandell I agree that it is a disadvantage that you now have to list all plugins explicitly in the override.
However, on an individual setup you may only need a few of them anyway. On an embedded system you might even want to keep it small.
