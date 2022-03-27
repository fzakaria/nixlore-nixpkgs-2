From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: 8.10 -> 8.20, unstable-2021-05-05 -> 2022-03-14, cleanup, add myself as maintainer
Date: Sun, 27 Mar 2022 15:57:49 +0000
Message-ID: <165846.rc835927951@nixpkgs.nixlore.dev>
In-Reply-To: <165846.patch.687834f44d67@nixpkgs.nixlore.dev>
References: <165846@nixpkgs.nixlore.dev> <165846.patch.687834f44d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165846#discussion_r835927951
X-GitHub-Login: SuperSandro2000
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

```suggestion
    ++ lib.optional stdenv.isDarwin PCSC;
```
