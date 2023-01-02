From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shim: init at 15.7
Date: Mon, 02 Jan 2023 22:48:50 +0000
Message-ID: <208808.rc1060204895@nixpkgs.nixlore.dev>
In-Reply-To: <208808.rc1060202350@nixpkgs.nixlore.dev>
References: <208808@nixpkgs.nixlore.dev> <208808.rc1060202350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208808#discussion_r1060204895
X-GitHub-Login: RaitoBezarius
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

hm agreed, but I'm not sure, it's an enough reason but no strong feeling
