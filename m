From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Mon, 28 Sep 2020 09:28:50 +0000
Message-ID: <98299.rc495806676@nixpkgs.nixlore.dev>
In-Reply-To: <98299.patch.7787fd2413c9@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.patch.7787fd2413c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r495806676
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -85,9 +124,10 @@ in stdenv.mkDerivation {
> [...]
>        stdenv.lib.optional withLibseccomp libseccomp ++
> -    [ libffi audit lz4 bzip2 libapparmor
> -      iptables gnu-efi
> -    ] ++ stdenv.lib.optional withSelinux libselinux;
> +      [ libffi audit lz4 bzip2 libapparmor iptables ] ++
> +      stdenv.lib.optional withEfi gnu-efi ++
> +      stdenv.lib.optional withSelinux libselinux ++
> +      stdenv.lib.optionals withHomed [ cryptsetup.dev p11-kit libfido2 ];

We don't want cryptsetup only when homed is enabled - This is also generally useful to have systemd understand (and act upon) `/etc/crypttab` on - see https://github.com/NixOS/nixpkgs/pull/66856

Maybe adding another `withCryptsetup` flag that sets `-Dcryptsetup=true`, and is a requirement for `withHomed`?

Looking at https://github.com/NixOS/nixpkgs/pull/97008/files#diff-036410e9211b4336186fc613f7200b12R18035, it seems to be fine if this would be set to `false` for `systemdMinimal`.
