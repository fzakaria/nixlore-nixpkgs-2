From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: add option to use p11-kit
Date: Thu, 19 Nov 2020 15:42:35 +0000
Message-ID: <96763.rc526988026@nixpkgs.nixlore.dev>
In-Reply-To: <96763.patch.b9bb98cf49c2@nixpkgs.nixlore.dev>
References: <96763@nixpkgs.nixlore.dev> <96763.patch.b9bb98cf49c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96763#discussion_r526988026
X-GitHub-Login: andir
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

So, how do we gurantee that the ABI between this "fake" output and the one defined in the header files matches? Is that defined in the PKCS#11 standard?
