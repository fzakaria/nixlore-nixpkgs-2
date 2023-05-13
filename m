From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: init at unstable-2023-04-12
Date: Sat, 13 May 2023 19:38:48 +0000
Message-ID: <231127.rc1193029756@nixpkgs.nixlore.dev>
In-Reply-To: <231127.patch.b30ab8f1de88@nixpkgs.nixlore.dev>
References: <231127@nixpkgs.nixlore.dev> <231127.patch.b30ab8f1de88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231127#discussion_r1193029756
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/unixbench/default.nix b/pkgs/development/tools/misc/unixbench/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +      --replace 'Run ' 'ubench '
> +    pandoc -f rst -t man USAGE -o ubench.1
> +    installManPage ubench.1
> +  '';
> +
> +  preFixup = ''
> +    substituteInPlace $out/libexec/pgms/multi.sh \
> +      --replace '/bin/sh "$' '${bash}/bin/sh "$'

This substitute should be unnecessary


https://github.com/NixOS/nixpkgs/blob/119f3406720b5eaa9b41c3efa9a7df3621b9dee4/nixos/modules/config/shells-environment.nix#L144-L147
