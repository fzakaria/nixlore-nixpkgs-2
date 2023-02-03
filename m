From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add a simpler explanation of dependencies
Date: Fri, 03 Feb 2023 20:18:35 +0000
Message-ID: <213403.rc1096240986@nixpkgs.nixlore.dev>
In-Reply-To: <213403.patch.a89efdfbda29@nixpkgs.nixlore.dev>
References: <213403@nixpkgs.nixlore.dev> <213403.patch.a89efdfbda29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213403#discussion_r1096240986
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -116,6 +116,66 @@ On Linux, `stdenv` also includes the `patchelf` utility.
> [...]
> +
> +  doCheck = true;
> +  nativeCheckInputs = [ util-linux qemu ];
> +  checkPhase = '' [elided] '';
> +}
> +```
> +
> +`makeWrapper` is a setup hook, i.e. a shell script sourced by the generic builder of `stdenv`. It is thus executed during build and a `nativeBuildInputs`. `pkg-config` is a build tool which the configure script of `solo5` expects to be on `$PATH` during build: it is thus a `nativeBuildInputs`. `libseccomp` is a library referenced by `$out/bin/solo5-elftool`. As it is used at runtime, it is a `buildInputs`. Tests need `qemu` and `getopt` (from `util-linux`) on `$PATH`, these go to `nativeCheckInputs`.

"is … `nativeBuildInputs`" sounds very clunky. maybe better to write it as `is … a native build input" or "must be added to `nativeBuildInputs`"? same for the other instances.
