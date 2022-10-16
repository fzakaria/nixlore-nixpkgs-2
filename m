From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP nixos/opengl: move to hardware.drivers
Date: Sun, 16 Oct 2022 17:52:03 +0000
Message-ID: <158079.rc996472779@nixpkgs.nixlore.dev>
In-Reply-To: <158079.rc996428706@nixpkgs.nixlore.dev>
References: <158079@nixpkgs.nixlore.dev> <158079.rc996428706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079#discussion_r996472779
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

what's the desired way forward? I thought this was the canonical way to do it.

I only added the first 4 `opengl` lines, the `vaapiDrivers` and `s3tc` lines existed already.
https://github.com/NixOS/nixpkgs/blob/a941ed551305a3b21489b59bda2330b9faafcbdb/nixos/modules/hardware/opengl.nix#L28-L31

The `driSupport` I removed because all the consuming logic just was never used and implied.
