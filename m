From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add a simpler explanation of dependencies
Date: Wed, 08 Feb 2023 13:24:55 +0000
Message-ID: <213403.rc1100138372@nixpkgs.nixlore.dev>
In-Reply-To: <213403.rc1099518317@nixpkgs.nixlore.dev>
References: <213403@nixpkgs.nixlore.dev> <213403.rc1099518317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213403#discussion_r1100138372
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -116,6 +116,65 @@ On Linux, `stdenv` also includes the `patchelf` utility.
> [...]
> +  doCheck = true;
> +  nativeCheckInputs = [ util-linux qemu ];
> +  checkPhase = '' [elided] '';
> +}
> +```
> +
> +`makeWrapper` is a setup hook, i.e. a shell script sourced by the generic builder of `stdenv`. It is thus executed during build and must be added to `nativeBuildInputs`. `pkg-config` is a build tool which the configure script of `solo5` expects to be on `$PATH` during build: therefore, it must be added to `nativeBuildInputs`. `libseccomp` is a library referenced by `$out/bin/solo5-elftool`. As it is used at runtime, it must be added to `buildInputs`. Tests need `qemu` and `getopt` (from `util-linux`) on `$PATH`, these must be added to `nativeCheckInputs`.
> +Finally, notice that some dependencies are injected directly in the shell code of phases: `syslinux`, `dosfstools`, `mtools`, and `parted`. This is perfectly fine. Nix will detect that they are present in the output `$out` and will mark them as runtime dependencies even if they are not present in `buildInputs`.

Actually, not even being in `buildInputs` ensures the packages will end up as runtime dependencies – that only works for ELF files when the libraries are listed `DT_NEEDED`, which prevents the stripping from removing the store references from `DT_RUNPATH`.

Maybe we want to add a note about the reference detection, linking to Nix manual?
