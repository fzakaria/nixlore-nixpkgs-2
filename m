From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: fix build with musl
Date: Fri, 16 Apr 2021 06:21:31 +0000
Message-ID: <119569.rc614588492@nixpkgs.nixlore.dev>
In-Reply-To: <119569.patch.64e1ca3e1adb@nixpkgs.nixlore.dev>
References: <119569@nixpkgs.nixlore.dev> <119569.patch.64e1ca3e1adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119569#discussion_r614588492
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
> @@ -49,8 +49,10 @@ stdenv.mkDerivation {
>      sed '2iexit 77' -i tests/{pkgconfig,fastopen}.sh
>      sed '/^void doit(void)/,/^{/ s/{/{ exit(77);/' -i tests/{trust-store,psk-file}.c
>      sed 's:/usr/lib64/pkcs11/ /usr/lib/pkcs11/ /usr/lib/x86_64-linux-gnu/pkcs11/:`pkg-config --variable=p11_module_path p11-kit-1`:' -i tests/p11-kit-trust.sh
> -  '' + lib.optionalString stdenv.hostPlatform.isMusl '' # See https://gitlab.com/gnutls/gnutls/-/issues/945
> +  '' + lib.optionalString (stdenv.hostPlatform.isMusl && lib.versionOlder version "3.7") '' # See https://gitlab.com/gnutls/gnutls/-/issues/945
>      sed '2iecho "certtool tests skipped in musl build"\nexit 0' -i tests/cert-tests/certtool
> +  '' + lib.optionalString (stdenv.hostPlatform.isMusl && lib.versionAtLeast version "3.7") ''

I think all these version switches are here historically. We only have a single version of it and they can be removed. At minimum we should not introduce new ones. So just fix it for the new version.
