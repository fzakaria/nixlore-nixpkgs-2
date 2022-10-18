From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP nixos/opengl: move to hardware.drivers
Date: Tue, 18 Oct 2022 20:10:30 +0000
Message-ID: <158079.rc998664108@nixpkgs.nixlore.dev>
In-Reply-To: <158079.rc996428706@nixpkgs.nixlore.dev>
References: <158079@nixpkgs.nixlore.dev> <158079.rc996428706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079#discussion_r998664108
X-GitHub-Login: jonringer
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

didn't realise this existed. It should be used more often, as a lot times I just reference similar modules for correctness
