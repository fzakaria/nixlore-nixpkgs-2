From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] UEFI cross: don't overthink it
Date: Wed, 26 Apr 2023 22:07:16 +0000
Message-ID: <228374.rc1178443508@nixpkgs.nixlore.dev>
In-Reply-To: <228374.rc1178335028@nixpkgs.nixlore.dev>
References: <228374@nixpkgs.nixlore.dev> <228374.rc1178335028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228374#discussion_r1178443508
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -520,7 +520,7 @@ stdenv.mkDerivation {
>      ''
>  
>      # TODO: categorize these and figure out a better place for them
> -    + optionalString hostPlatform.isCygwin ''
> +    + optionalString (hostPlatform.isCygwin || targetPlatform.isMSVC) ''

Oh, I see the linked bug report mentions it just doesn't do anything on MinGW.  So in that case I guess it should just be `targetPlatform.isWindows`.
