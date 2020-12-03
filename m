From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: fix bash-completion location
Date: Thu, 03 Dec 2020 13:09:22 +0000
Message-ID: <105684.rc535212839@nixpkgs.nixlore.dev>
In-Reply-To: <105684.rc534480918@nixpkgs.nixlore.dev>
References: <105684@nixpkgs.nixlore.dev> <105684.rc534480918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105684#discussion_r535212839
X-GitHub-Login: zimbatm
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

Yes, that was the purpose. If a new file gets added in future releases, we want to know about it.
