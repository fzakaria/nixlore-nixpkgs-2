From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: includes missing edk2-aarch64-code.fd on aarch64-darwin
Date: Sun, 06 Mar 2022 21:01:15 +0000
Message-ID: <163015.rc820286411@nixpkgs.nixlore.dev>
In-Reply-To: <163015.patch.24d04d8ad228@nixpkgs.nixlore.dev>
References: <163015@nixpkgs.nixlore.dev> <163015.patch.24d04d8ad228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163015#discussion_r820286411
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
> @@ -74,6 +83,9 @@ buildGoModule rec {
>      PREFIX=$out make install.completions
>      MANDIR=$man/share/man make install.man
>      runHook postInstall
> +  '' + lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
> +      mkdir $out/share/qemu
> +      ln -s ${qemu}/share/qemu/edk2-aarch64-code.fd $out/share/qemu

This would be done by adding it to the symlinkJoin in the wrapper anyway.
