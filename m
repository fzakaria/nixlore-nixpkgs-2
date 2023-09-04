From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.9.4 -> 1.9.5
Date: Mon, 04 Sep 2023 14:46:29 +0000
Message-ID: <253255.rc1315028962@nixpkgs.nixlore.dev>
In-Reply-To: <253255.patch.bed24e663698@nixpkgs.nixlore.dev>
References: <253255@nixpkgs.nixlore.dev> <253255.patch.bed24e663698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253255#discussion_r1315028962
X-GitHub-Login: Mic92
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

Unless this service opens a tcp port default, should we not just enable it?
