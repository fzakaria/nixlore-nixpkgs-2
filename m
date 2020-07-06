From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add ufetch-nixos package
Date: Mon, 06 Jul 2020 00:08:42 +0000
Message-ID: <91428.rc449934459@nixpkgs.nixlore.dev>
In-Reply-To: <91428.rc449909528@nixpkgs.nixlore.dev>
References: <91428@nixpkgs.nixlore.dev> <91428.rc449909528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91428#discussion_r449934459
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ufetch-nixos/default.nix b/pkgs/tools/misc/ufetch-nixos/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out
> +    cp ${src} $out
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Tiny system info for NixOS";
> +    homepage = "https://gitlab.com/jschx/-/blob/master/ufetch-nixos";

You can use `patchShebangs` function to patch shebangs to a bash in Nix store. But by default it is done automatically for all executable files in package:

https://github.com/NixOS/nixpkgs/blob/1e835d98c5d63a24a348e3510c8670ffca211392/pkgs/build-support/setup-hooks/patch-shebangs.sh#L1-L10
