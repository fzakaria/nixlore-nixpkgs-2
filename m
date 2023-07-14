From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: refactor, add service and electron app
Date: Fri, 14 Jul 2023 15:37:17 +0000
Message-ID: <238857.rc1263873855@nixpkgs.nixlore.dev>
In-Reply-To: <238857.patch.82fc0c6e96d9@nixpkgs.nixlore.dev>
References: <238857@nixpkgs.nixlore.dev> <238857.patch.82fc0c6e96d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238857#discussion_r1263873855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pritunl-client/default.nix b/pkgs/tools/networking/pritunl-client/default.nix
> @@ -1,35 +1,143 @@
> [...]
> +
> +    mkdir -p $out/lib/
> +    cp -r client $out/lib/pritunl_client_electron
> +
> +    makeWrapper ${electron}/bin/electron $out/bin/pritunl-client-electron \
> +      --add-flags $out/lib/pritunl_client_electron
> +
> +  '' + lib.optionalString stdenv.isLinux ''

It wouldn't hurt to also install them on mac but that wouldn't be that correct I guess
