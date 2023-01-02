From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Mon, 02 Jan 2023 21:06:10 +0000
Message-ID: <208793.rc1060188690@nixpkgs.nixlore.dev>
In-Reply-To: <208793.rc1060180472@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.rc1060180472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1060188690
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/cmdline-tools.nix b/pkgs/development/mobile/androidenv/cmdline-tools.nix
> @@ -0,0 +1,44 @@
> [...]
> +    export ANDROID_SDK_ROOT="$out/libexec/android-sdk"
> +
> +    # Wrap all scripts that require JAVA_HOME
> +    for i in $ANDROID_SDK_ROOT/cmdline-tools/${cmdLineToolsVersion}/bin
> +    do
> +      find $i -maxdepth 1 -type f -executable | while read program
> +      do
> +        if grep -q "JAVA_HOME" $program

Fixed on [41acb57](https://github.com/NixOS/nixpkgs/pull/208793/commits/41acb572e21fd2d1776a0e148d059a2188d68dad)
