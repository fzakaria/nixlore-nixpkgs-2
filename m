From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add a simpler explanation of dependencies
Date: Fri, 10 Feb 2023 17:39:53 +0000
Message-ID: <213403.rc1103045001@nixpkgs.nixlore.dev>
In-Reply-To: <213403.patch.a89efdfbda29@nixpkgs.nixlore.dev>
References: <213403@nixpkgs.nixlore.dev> <213403.patch.a89efdfbda29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213403#discussion_r1103045001
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -116,6 +116,82 @@ On Linux, `stdenv` also includes the `patchelf` utility.
> [...]
> +- `pkg-config` is a build tool which the configure script of `solo5` expects to be on `$PATH` during the build:
> +  therefore, it must be added to `nativeBuildInputs`.
> +- `libseccomp` is a library linked into `$out/bin/solo5-elftool`.
> +  As it is used at runtime, it must be added to `buildInputs`.
> +- Tests need `qemu` and `getopt` (from `util-linux`) on `$PATH`, these must be added to `nativeCheckInputs`.
> +- Some dependencies are injected directly in the shell code of phases: `syslinux`, `dosfstools`, `mtools`, and `parted`.
> +In this specific case, they will end up in the output of the derivation (`$out` here).
> +As Nix marks dependencies whose absolute path is present in the output as runtime dependencies, adding `syslinux` etc. to `buildInputs` is unnecessary.

```suggestion
As Nix marks dependencies whose absolute path is present in the output as runtime dependencies, adding them to `buildInputs` is not required.
```
