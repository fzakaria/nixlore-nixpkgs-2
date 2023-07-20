From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix ukify (to cross compile)
Date: Thu, 20 Jul 2023 20:15:32 +0000
Message-ID: <244531.rc1269920288@nixpkgs.nixlore.dev>
In-Reply-To: <244531.patch.dc42ccec8763@nixpkgs.nixlore.dev>
References: <244531@nixpkgs.nixlore.dev> <244531.patch.dc42ccec8763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244531#discussion_r1269920288
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -731,6 +741,11 @@ stdenv.mkDerivation (finalAttrs: {
>      done
>    '' + lib.optionalString withEfi ''
>      mv $out/dont-strip-me $out/lib/systemd/boot/efi
> +  '' + lib.optionalString withUkify ''
> +    # To cross compile a derivation that builds a UKI with ukify, we need to wrap
> +    # ukify with the correct binutils. When wrapping, no splicing happens so we
> +    # have to explicitly pull binutils from buildPackages.
> +    wrapProgram $out/lib/systemd/ukify --set PATH ${lib.makeBinPath [ buildPackages.binutils ] }

```suggestion
    wrapProgram $out/lib/systemd/ukify --set PATH ${lib.makeBinPath [ targetPackages.stdenv.cc.bintools ] }
```
