From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: init at unstable-2023-04-12
Date: Sat, 13 May 2023 19:44:40 +0000
Message-ID: <231127.rc1193030324@nixpkgs.nixlore.dev>
In-Reply-To: <231127.rc1193029756@nixpkgs.nixlore.dev>
References: <231127@nixpkgs.nixlore.dev> <231127.rc1193029756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231127#discussion_r1193030324
X-GitHub-Login: Aleksanaa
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

> This substitute should be unnecessary

It's completely necessary. Expect your packages working on non-NixOS distros with nix installed, and nix-darwin.
