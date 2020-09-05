From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Sat, 05 Sep 2020 15:54:03 +0000
Message-ID: <97051.rc483963058@nixpkgs.nixlore.dev>
In-Reply-To: <97051.rc483712036@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev> <97051.rc483712036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#discussion_r483963058
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -19,7 +19,34 @@
> [...]
> +      [ linuxHeaders libcap curl.dev kmod xz pam acl
> +        libuuid glib libgcrypt libgpgerror libidn2
> +        pcre2 ] ++
> +        stdenv.lib.optional withKexectools kexectools ++
> +        stdenv.lib.optional withLibseccomp libseccomp ++
> +      [ libffi audit lz4 bzip2 libapparmor
> +        iptables gnu-efi
> +      ] ++ stdenv.lib.optional withSelinux libselinux;

(Now it appears to work fine.)

I tried to start with empty `mkDerivation` instead of overriding the systemd one, but I couldn't come with anything simple.  Just making the meson configure pass isn't easy &ndash; it requires lots of stuff that's useless for libudev but I see no easy way of turning these off (`*Inputs`, `mesonFlags`, etc.) &ndash; honestly it feels that maintainability will be easiest when those two derivations only have minimal differences (full systemd and libudev).
