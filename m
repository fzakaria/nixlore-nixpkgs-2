From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Fri, 23 Jun 2023 14:12:02 +0000
Message-ID: <239201.rc1239871414@nixpkgs.nixlore.dev>
In-Reply-To: <239201.patch.6008246790d4@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev> <239201.patch.6008246790d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#discussion_r1239871414
X-GitHub-Login: flokli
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

We can move this into the 0020-*.patch directly, it'll be less brittle.
