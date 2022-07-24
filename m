From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: fix android ndk
Date: Sun, 24 Jul 2022 18:28:42 +0000
Message-ID: <182697.rc928296116@nixpkgs.nixlore.dev>
In-Reply-To: <182697.rc928294486@nixpkgs.nixlore.dev>
References: <182697@nixpkgs.nixlore.dev> <182697.rc928294486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182697#discussion_r928296116
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -23,9 +23,6 @@ deployAndroidPackage {
>      # to still support the old standalone toolchains builds.
>      if [ -d $out/libexec/android-sdk/ndk ] && [ ! -d $out/libexec/android-sdk/ndk-bundle ]; then
>          ln -sf $out/libexec/android-sdk/ndk/${package.revision} $out/libexec/android-sdk/ndk-bundle
> -    else
> -        echo "The ndk-bundle layout has changed. The nix expressions have to be updated!"
> -        exit 1

In that case I would do `elif [ ! -d $out/libexec/android-sdk/ndk-bundle ]` instead of removing this else branch all together. I did not test all the ndk versions but ndks older than 19 are no longer supported https://github.com/NixOS/nixpkgs/pull/160554#discussion_r810449633
