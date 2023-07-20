From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix ukify (to cross compile)
Date: Thu, 20 Jul 2023 20:14:57 +0000
Message-ID: <244531.rc1269919842@nixpkgs.nixlore.dev>
In-Reply-To: <244531.patch.dc42ccec8763@nixpkgs.nixlore.dev>
References: <244531@nixpkgs.nixlore.dev> <244531.patch.dc42ccec8763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244531#discussion_r1269919842
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -242,6 +242,16 @@ stdenv.mkDerivation (finalAttrs: {
>      # BPF does not work with stack protector
>      substituteInPlace src/core/bpf/meson.build \
>        --replace "clang_flags = [" "clang_flags = [ '-fno-stack-protector',"
> +  '' + lib.optionalString withUkify ''
> +    substituteInPlace src/ukify/ukify.py \
> +      --replace \
> +      "'readelf'" \
> +      "'${buildPackages.binutils.targetPrefix}readelf'"

```suggestion
      "'${targetPackages.stdenv.cc.bintools.targetPrefix}readelf'"
```
