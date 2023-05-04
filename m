From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add support for EPBF process monitor
Date: Thu, 04 May 2023 18:34:50 +0000
Message-ID: <229627.rc1185371573@nixpkgs.nixlore.dev>
In-Reply-To: <229627.patch.37d44c183a15@nixpkgs.nixlore.dev>
References: <229627@nixpkgs.nixlore.dev> <229627.patch.37d44c183a15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229627#discussion_r1185371573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/opensnitch-ebpf/default.nix b/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "opensnitch_ebpf";
> +  version = "1.5.2-${kernel.version}";
> +
> +  srcs = [
> +    kernel.src
> +    (pkgs.opensnitch.src.overrideAttrs (old: { name = "opensnitch-source"; }))

Can't we use a mv, cp or symlink instead?
