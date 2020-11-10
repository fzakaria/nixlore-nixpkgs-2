From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 6.6.0 -> 6.8.0
Date: Tue, 10 Nov 2020 16:15:33 +0000
Message-ID: <103309.rc520688316@nixpkgs.nixlore.dev>
In-Reply-To: <103309.patch.87a292adbd1c@nixpkgs.nixlore.dev>
References: <103309@nixpkgs.nixlore.dev> <103309.patch.87a292adbd1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103309#discussion_r520688316
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -66,45 +66,46 @@ in stdenv.mkDerivation rec {
> [...]
> -    "--with-polkit"
> +  mesonFlags = let
> +    opt = option: enable: "-D${option}=${if enable then "enabled" else "disabled"}";
> +  in [
> +    "-Dauto_features=disabled"
> +    "-Drunstatedir=/run"
> +    "-Dlocalstatedir=/var"
> +    "-Dsysconfdir=/var/lib"

This is weird, `--sysconfdir` should typically be `/etc`. Also note that you might need a patch like [this one](https://github.com/NixOS/nixpkgs/blob/fd950b9fc7bc97f38b5583bd08e3840834ea6712/pkgs/os-specific/linux/firmware/fwupd/add-option-for-installation-sysconfdir.patch) since ninja does not allow configuring variables at installation time.
