From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Sun, 05 Mar 2023 03:32:19 +0000
Message-ID: <217249.rc1125591586@nixpkgs.nixlore.dev>
In-Reply-To: <217249.patch.3be2b599651b@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev> <217249.patch.3be2b599651b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#discussion_r1125591586
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -661,7 +673,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postInstall = ''
>      mkdir -p $out/example/systemd
> -    mv $out/lib/{modules-load.d,binfmt.d,sysctl.d,tmpfiles.d} $out/example
> +    mv $out/lib/{binfmt.d,sysctl.d,tmpfiles.d} $out/example

Missed this one initially, which was failing the build. Now fixed.
