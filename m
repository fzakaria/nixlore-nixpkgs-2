From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: refactor, add service and electron app
Date: Thu, 22 Jun 2023 13:49:05 +0000
Message-ID: <238857.rc1238560536@nixpkgs.nixlore.dev>
In-Reply-To: <238857.rc1238544669@nixpkgs.nixlore.dev>
References: <238857@nixpkgs.nixlore.dev> <238857.rc1238544669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238857#discussion_r1238560536
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pritunl-client/default.nix b/pkgs/tools/networking/pritunl-client/default.nix
> @@ -1,27 +1,144 @@
> [...]
> +    ln -s ${service}/bin/pritunl-client-service $out/bin/
> +
> +    mkdir -p $out/lib/
> +    cp -r client $out/lib/pritunl_client_electron
> +
> +    makeWrapper ${electron}/bin/electron $out/bin/pritunl-client-electron \
> +      --add-flags $out/lib/pritunl_client_electron \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [gcc-unwrapped.lib]}"

Not even needed, as we're running `bin/electron` directly. Just added it as copied from somewhere else.
