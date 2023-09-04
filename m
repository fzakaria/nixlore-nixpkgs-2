From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.9.4 -> 1.9.5
Date: Mon, 04 Sep 2023 15:06:46 +0000
Message-ID: <253255.rc1315047332@nixpkgs.nixlore.dev>
In-Reply-To: <253255.rc1315028962@nixpkgs.nixlore.dev>
References: <253255@nixpkgs.nixlore.dev> <253255.rc1315028962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253255#discussion_r1315047332
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -220,9 +221,10 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dsysconfdir_install=${placeholder "out"}/etc"
>      "-Defi_os_dir=nixos"
>      "-Dplugin_modem_manager=enabled"
> -
>      # We do not want to place the daemon into lib (cyclic reference)
>      "--libexecdir=${placeholder "out"}/libexec"
> +  ] ++ lib.optionals (!enablePassim) [
> +    "-Dpassim=disabled"

Yeah, I will look into it, didn't have the time yet. We can do this in a separate PR as well, since we'll need to package passim first.

Passim seems to be a separate systemd service, so we can compile fwupd with passim support enabled, and then add a nixos module option to optionally enable the systemd service.
