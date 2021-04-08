From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: 0.10.1 -> 0.11.0
Date: Thu, 08 Apr 2021 16:26:38 +0000
Message-ID: <118819.rc609879752@nixpkgs.nixlore.dev>
In-Reply-To: <118819.patch.a5aa71ee4734@nixpkgs.nixlore.dev>
References: <118819@nixpkgs.nixlore.dev> <118819.patch.a5aa71ee4734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118819#discussion_r609879752
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tremor-rs/default.nix b/pkgs/tools/misc/tremor-rs/default.nix
> @@ -27,8 +27,8 @@ rustPlatform.buildRustPackage rec {
>  
>    LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
>  
> -  # OPENSSL_NO_VENDOR - If set, always find OpenSSL in the system, even if the vendored feature is enabled.
> -  OPENSSL_NO_VENDOR = 1;
> +  # OPENSSL_STATIC - If set, the crate will statically link to OpenSSL rather than dynamically link.
> +  OPENSSL_STATIC = 1;

I don't think static linking is desirable? Even with dynamic linking, the specific OpenSSL version is pinned with Nix, and static linking would only waste a bit of space. It appears to work fine without this flag.

EDIT: Should note I was testing on Darwin, which doesn't appear to link OpenSSL. I guess all uses of OpenSSL are via native-tls, so it's using Security.framework on Darwin instead:

```
$ otool -L ./result/bin/tremor
./result/bin/tremor:
	/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
	/System/Library/Frameworks/Security.framework/Versions/A/Security (compatibility version 1.0.0, current version 57740.60.18)
	@rpath/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1454.90.0)
	/nix/store/gx1qsr9yzhdbgpi40xfqfakg81vh8941-libiconv-50/lib/libiconv.dylib (compatibility version 7.0.0, current version 7.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
	/nix/store/8w9mqxb21fr4a7i3wwr0qj5q5z6z6mwa-Libsystem-1238.60.2/lib/libresolv.9.dylib (compatibility version 1.0.0, current version 1.0.0)
```
