From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shim: init at 15.7
Date: Tue, 03 Jan 2023 00:18:03 +0000
Message-ID: <208808.rc1060217065@nixpkgs.nixlore.dev>
In-Reply-To: <208808.rc1060202350@nixpkgs.nixlore.dev>
References: <208808@nixpkgs.nixlore.dev> <208808.rc1060202350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208808#discussion_r1060217065
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/shim/default.nix b/pkgs/tools/misc/shim/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  makeFlags =
> +    lib.optional (vendorCertFile != null) "VENDOR_CERT_FILE=${vendorCertFile}"
> +    ++ lib.optional (defaultLoader != null) "DEFAULT_LOADER=${defaultLoader}"
> +    ++ [ target ];
> +
> +  installPhase = ''
> +    mkdir $out
> +    cp ${target} $out/

Other code places this usually in `$out/share/<program>/..`. But having it in `$out` is probably also fine.
