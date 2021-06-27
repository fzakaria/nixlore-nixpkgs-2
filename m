From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Sun, 27 Jun 2021 15:14:12 +0000
Message-ID: <128134.rc659336225@nixpkgs.nixlore.dev>
In-Reply-To: <128134.patch.66fe28972494@nixpkgs.nixlore.dev>
References: <128134@nixpkgs.nixlore.dev> <128134.patch.66fe28972494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128134#discussion_r659336225
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/linux-kernel.xml b/nixos/doc/manual/configuration/linux-kernel.xml
> @@ -27,14 +29,13 @@ zcat /proc/config.gz
> [...]
> -  { linux_3_4 = pkgs.linux_3_4.override {
> -      extraConfig =
> -        ''
> -          KGDB y
> -        '';
> -    };
> +nixpkgs.config.packageOverrides = pkgs: pkgs.lib.recursiveUpdate pkgs {
> +  linuxKernel.kernels.linux_3_4 = pkgs.linuxKernel.kernels.linux_3_4.override {

should be fine to bump 3_9 with a kernel actually available.
