From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: fix bash-completion location
Date: Thu, 03 Dec 2020 09:28:43 +0000
Message-ID: <105684.rc535000378@nixpkgs.nixlore.dev>
In-Reply-To: <105684.rc534480918@nixpkgs.nixlore.dev>
References: <105684@nixpkgs.nixlore.dev> <105684.rc534480918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105684#discussion_r535000378
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
> @@ -38,19 +38,28 @@ stdenv.mkDerivation rec {
> [...]
> -        xz $out/lib/modules/${kernel.modDirVersion}/extra/sysdig-probe.ko
> -    fi
> -  '';
> +  postInstall =
> +    ''
> +      # Fix the bash completion location
> +      installShellCompletion --bash $out/etc/bash_completion.d/sysdig
> +      rm $out/etc/bash_completion.d/sysdig

I think this is a check that exactly one file is removed (and some directories), which makes sense for something as generic as `$out/etc`
