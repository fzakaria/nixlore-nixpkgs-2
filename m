From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP nixos/opengl: move to hardware.drivers
Date: Sun, 16 Oct 2022 11:18:51 +0000
Message-ID: <158079.rc996428706@nixpkgs.nixlore.dev>
In-Reply-To: <158079.patch.0597622af7b7@nixpkgs.nixlore.dev>
References: <158079@nixpkgs.nixlore.dev> <158079.patch.0597622af7b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079#discussion_r996428706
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

Please only start warning when the new options are available on all supported releases. To sketch the issue, otherwise, you're putting "3rd party" repos in a spot where they have to behave differently for each version just to avoid user complaints about warnings. This "3rd party" includes `nixos-hardware`.
