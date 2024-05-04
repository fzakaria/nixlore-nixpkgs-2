From: "danjujan" <danjujan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineflash: init at 0.5.4
Date: Sat, 04 May 2024 20:11:35 +0000
Message-ID: <243312.rc1590118056@nixpkgs.nixlore.dev>
In-Reply-To: <243312.patch.5ad3090adc4e@nixpkgs.nixlore.dev>
References: <243312@nixpkgs.nixlore.dev> <243312.patch.5ad3090adc4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243312#discussion_r1590118056
X-GitHub-Login: danjujan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pineflash/package.nix b/pkgs/by-name/pi/pineflash/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +      --replace 'dfupath = "dfu-util";' 'dfupath = "${dfu-util}/bin/dfu-util";' \
> +      --replace 'blisppath = "blisp";' 'blisppath = "${blisp}/bin/blisp";'
> +    # Darwin
> +    substituteInPlace src/submodules/flash.rs \
> +        --replace 'Command::new("dfu-util")' 'Command::new("${dfu-util}/bin/dfu-util")' \
> +        --replace 'Command::new("blisp")' 'Command::new("${blisp}/bin/blisp")'
> +  '';
> +

```suggestion

  postFixup = ''
    patchelf $out/bin/${pname} \
      --add-rpath ${lib.makeLibraryPath [libxkbcommon wayland]}
  '';

```
