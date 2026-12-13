From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cups-brother-mfcl2800dw, dwarfs, proton-pass: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 04:46:21 +0000
Message-ID: <601565.rc4902404061@nixpkgs.nixlore.dev>
In-Reply-To: <601565.rc4901115251@nixpkgs.nixlore.dev>
References: <601565@nixpkgs.nixlore.dev> <601565.rc4901115251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601565#discussion_r4902404061
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass/darwin.nix b/pkgs/by-name/pr/proton-pass/darwin.nix
> @@ -17,8 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    src = passthru.sources.${stdenv.hostPlatform.system};
>  
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
>    nativeBuildInputs = [ undmg ];
>  
> +  buildInputs = [ bashNonInteractive ]; # Shebang of uninstall.sh

With strictDeps, `patchShebangs` looks for interpreters only in buildInputs, so without bashNonInteractive there `uninstall.sh` keeps `#!/bin/sh` and the output loses its bash reference (checked on aarch64-darwin).  With it, the output is the same as before.
