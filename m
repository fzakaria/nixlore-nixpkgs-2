From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: use emulator from the path that makes it find qemu
Date: Sun, 04 Dec 2022 17:42:22 +0000
Message-ID: <202088.rc1039006413@nixpkgs.nixlore.dev>
In-Reply-To: <202088.patch.3799540f9f1a@nixpkgs.nixlore.dev>
References: <202088@nixpkgs.nixlore.dev> <202088.patch.3799540f9f1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202088#discussion_r1039006413
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -312,6 +312,11 @@ rec {
>            ln -s $i $out/bin
>        done
>  
> +      ${lib.optionalString includeEmulator ''
> +        rm $out/bin/emulator
> +        ln -s $out/libexec/android-sdk/emulator/emulator $out/bin
> +      ''}

needs comment
