From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: add option to use p11-kit
Date: Thu, 19 Nov 2020 16:53:31 +0000
Message-ID: <96763.rc527042479@nixpkgs.nixlore.dev>
In-Reply-To: <96763.rc526988026@nixpkgs.nixlore.dev>
References: <96763@nixpkgs.nixlore.dev> <96763.rc526988026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96763#discussion_r527042479
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
> @@ -126,6 +133,11 @@ in stdenv.mkDerivation rec {
>      chmod 0755 $out/bin/nss-config
>    '';
>  
> +  postInstall = stdenv.lib.optionalString useP11kit ''
> +    # Replace built-in trust with p11-kit connection
> +    ln -sf ${p11-kit}/lib/pkcs11/p11-kit-trust.so $out/lib/libnssckbi.so

It's a good question: the library is [designed](https://p11-glue.github.io/p11-glue/p11-kit/manual/trust-nss.html) to be used like this, so I assume it's ABI compatible with nss, but I'm not sure.

Even if it is, this could be an issue if nss introduces an ABI incompatible change and Nixpkgs is updated before p11-kit. It should be noted p11-kit is maintained and used by red hat, so it should be update quickly enough.
