From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Thu, 26 Jan 2023 18:01:26 +0000
Message-ID: <212328.rc1088177453@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1087608331@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1087608331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1088177453
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/package.nix b/pkgs/development/libraries/flutter-engine/package.nix
> @@ -0,0 +1,417 @@
> [...]
> +                --target-dir $runtimeMode \
> +                --target-os ${targetOS} \
> +                ${optionalString args'.enableFontconfig "--enable-fontconfig"} \
> +                ${optionalString (targetOS != "wasm") "--${targetOS}-cpu ${targetCPU}"} \
> +                ''${configureFlags[@]}
> +            '';
> +
> +            buildPhase = ''

https://github.com/NixOS/nixpkgs/pull/212328/files#diff-dc69ccff28f124ab7e96c03b146167c0a901b6157be252e984ef46a1f13494feR314
Gonna try removing this argument. Maybe that will make it work or it could break stuff.
