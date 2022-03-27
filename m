From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: 8.10 -> 8.20, unstable-2021-05-05 -> 2022-03-14, cleanup, add myself as maintainer
Date: Sun, 27 Mar 2022 16:02:34 +0000
Message-ID: <165846.rc835928481@nixpkgs.nixlore.dev>
In-Reply-To: <165846.rc835927951@nixpkgs.nixlore.dev>
References: <165846@nixpkgs.nixlore.dev> <165846.rc835927951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165846#discussion_r835928481
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/common.nix b/pkgs/tools/networking/openconnect/common.nix
> @@ -0,0 +1,45 @@
> [...]
> +  configureFlags = [
> +    "--with-vpnc-script=${vpnc-scripts}/bin/vpnc-script"
> +    "--disable-nls"
> +    "--without-openssl-version-check"
> +  ];
> +
> +  buildInputs = [ gmp libxml2 stoken zlib (if useOpenSSL then openssl else gnutls) ]
> +    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.PCSC;

If I'm not mistaken, this is needed because the attrset passed to the function now is `darwin`, and not `PCSC`
