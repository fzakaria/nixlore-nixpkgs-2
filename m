From: "nesteroff" <nesteroff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Fri, 23 Jun 2023 14:27:44 +0000
Message-ID: <239201.rc1239890224@nixpkgs.nixlore.dev>
In-Reply-To: <239201.rc1239871414@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev> <239201.rc1239871414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#discussion_r1239890224
X-GitHub-Login: nesteroff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -365,6 +366,16 @@ stdenv.mkDerivation (finalAttrs: {
>    + ''
>      shopt -s extglob
>      patchShebangs tools test src/!(rpm|kernel-install|ukify) src/kernel-install/test-kernel-install.sh
> +  ''
> +  # Set LD_LIBRARY_PATH so that the timesyncd service can find the libnss_resolve.so.2 library
> +  + ''
> +    substituteInPlace units/systemd-timesyncd.service.in \

Here I'm setting LD_LIBRARY_PATH to $out/lib so that it can find libnss_resolve.so.2 in thy systemd directory which is always different like /nix/store/7d5lp02lnh4kcivmwkwx75g0a1z06znw-systemd/lib/. Is there a way to add it to the 0020-*.patch?
