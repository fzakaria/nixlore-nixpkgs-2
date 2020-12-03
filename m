From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: fix bash-completion location
Date: Thu, 03 Dec 2020 13:10:07 +0000
Message-ID: <105684.rc535213327@nixpkgs.nixlore.dev>
In-Reply-To: <105684.rc535002532@nixpkgs.nixlore.dev>
References: <105684@nixpkgs.nixlore.dev> <105684.rc535002532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105684#discussion_r535213327
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
> @@ -38,19 +38,28 @@ stdenv.mkDerivation rec {
> [...]
> +      rmdir $out/etc/bash_completion.d
> +      rmdir $out/etc
> +    ''
> +    + optionalString (kernel != null) ''
> +      make install_driver
> +      kernel_dev=${kernel.dev}
> +      kernel_dev=''${kernel_dev#/nix/store/}
> +      kernel_dev=''${kernel_dev%%-linux*dev*}

Maybe. This PR just indents that code so I think it's out of scope.
