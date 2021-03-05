From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 05 Mar 2021 21:25:37 +0000
Message-ID: <105026.rc588714500@nixpkgs.nixlore.dev>
In-Reply-To: <105026.patch.7eb1e3695dfa@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.patch.7eb1e3695dfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r588714500
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/signing-utils/utils.sh b/pkgs/os-specific/darwin/signing-utils/utils.sh
> @@ -0,0 +1,43 @@
> [...]
> +    rmdir "$tmpdir"
> +}
> +
> +checkRequiresSignature() {
> +    local file=$1
> +    local rc=0
> +
> +    @sigtool@/bin/sigtool --file "$file" check-requires-signature || rc=$?

This bails on fat binaries, leaving them with a broken signature after stripping:

```
$ file /tmp/libgcc_s.2.dylib
/tmp/libgcc_s.2.dylib: Mach-O universal binary with 1 architecture: [arm64:Mach-O 64-bit dynamically linked shared library arm64]
/tmp/libgcc_s.2.dylib (for architecture arm64):	Mach-O 64-bit dynamically linked shared library arm64
```
