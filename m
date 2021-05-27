From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Thu, 27 May 2021 11:07:19 +0000
Message-ID: <124181.rc640521941@nixpkgs.nixlore.dev>
In-Reply-To: <124181.patch.9e0ed182aa86@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.patch.9e0ed182aa86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r640521941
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

Using `makeOverridable` is not a good choice here. It masks all other inputs for possible overrides (besides failing to evaluate).
Since you need an override anyway to activate the plugin you could use `extraPackages` directly:
```
soapysdr-with-plugins = super.soapysdr-with-plugins.override {
  extraPackages = with super; [
    soapysdrplay
    <other plugins of your choice >
  ];
};
```
