From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-utils: 4.14 -> 4.19
Date: Tue, 07 Mar 2023 02:15:06 +0000
Message-ID: <219880.rc1127269463@nixpkgs.nixlore.dev>
In-Reply-To: <219880.rc1127259297@nixpkgs.nixlore.dev>
References: <219880@nixpkgs.nixlore.dev> <219880.rc1127259297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219880#discussion_r1127269463
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
> @@ -105,13 +107,16 @@ let
> [...]
> -      postFixup = let
> -        binPath = [ coreutils acpica-tools gnugrep gnused file ];
> -      in "wrapProgram $out/bin/acpidump-all --set PATH ${lib.makeBinPath binPath}";
> +      postFixup =
> +        let
> +          binPath = [ coreutils acpica-tools gnugrep gnused file ];
> +        in
> +        "wrapProgram $out/bin/acpidump-all --set PATH ${lib.makeBinPath binPath}";

Applied this change
