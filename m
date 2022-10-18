From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP nixos/opengl: move to hardware.drivers
Date: Tue, 18 Oct 2022 09:36:35 +0000
Message-ID: <158079.rc997966407@nixpkgs.nixlore.dev>
In-Reply-To: <158079.rc996428706@nixpkgs.nixlore.dev>
References: <158079@nixpkgs.nixlore.dev> <158079.rc996428706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079#discussion_r997966407
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/drivers.nix b/nixos/modules/hardware/drivers.nix
> @@ -0,0 +1,135 @@
> [...]
> +    (mkRenamedOptionModule [ "hardware" "opengl" "driSupport32Bit" ] [ "hardware" "drivers" "enable32bit" ])
> +    (mkRenamedOptionModule [ "services" "xserver" "vaapiDrivers" ] [ "hardware" "drivers" "packages" ])
> +    (mkRemovedOptionModule [ "hardware" "opengl" "s3tcSupport" ] ''
> +      S3TC support is now always enabled in Mesa.
> +    '')
> +    (mkRemovedOptionModule [ "hardware" "opengl" "driSupport" ] ''
> +      dri support is now always enabled in Mesa.
> +    '')

You could use `mkRenamedOptionModuleWith { sinceRelease = 2211; from = ...; to = ...; }`. This will start warning on `master` when 2205 is EOL.
