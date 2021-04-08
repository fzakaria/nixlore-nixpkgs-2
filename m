From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: 0.10.1 -> 0.11.0
Date: Thu, 08 Apr 2021 18:40:06 +0000
Message-ID: <118819.rc609995210@nixpkgs.nixlore.dev>
In-Reply-To: <118819.rc609879752@nixpkgs.nixlore.dev>
References: <118819@nixpkgs.nixlore.dev> <118819.rc609879752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118819#discussion_r609995210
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

 - What I was showing, `otool -L ...`, is the equivalent of `ldd ...` on Linux. 
 - A `*.dylib` (dynamic library) file is the same as an `*.so` (shared object) on Linux.
 - A 'framework bundle' is a directory that can combine a dylib with other associated files, often the C header files, but anything really.
 - In general, a 'bundle' on Darwin is directory that is presented as a single file. Frameworks are just one kind.
 - libSystem is the C standard library, what would be glibc on Linux.
 - CoreFoundation is a library that provides a lot of low-level stuff the system depends on: data structures, XML parsing, URL handling, etc.
 - Security.framework is the equivalent of OpenSSL, implementing cryptographic algorithms and TLS.

Some links:
 - https://developer.apple.com/library/archive/documentation/MacOSX/Conceptual/BPFrameworks/Concepts/FrameworkAnatomy.html
 - https://developer.apple.com/documentation/corefoundation
 - https://en.wikipedia.org/wiki/Bundle_(macOS)
 - https://en.wikipedia.org/wiki/Core_Foundation

The official docs can be a bit dense, though. Also not sure how useful this is without a macOS system to experiment with. 🙃

I have changes ready for Darwin support for this package, and can make a PR later. Just have to wait for this one to go through, because it conflicts.
