From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sun, 06 Dec 2020 22:07:06 +0000
Message-ID: <89775.rc537134288@nixpkgs.nixlore.dev>
In-Reply-To: <89775.rc537020362@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.rc537020362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r537134288
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
> @@ -0,0 +1,94 @@
> [...]
> +(pkgs.buildFHSUserEnv rec {
> +  name = "androidenv-demo";
> +  targetPkgs = pkgs: [ androidSdk platformTools jdk pkgs.android-studio ];
> +  runScript = "/bin/sh";
> +  profile = ''
> +    export LANG=C.UTF-8
> +    export LC_ALL=C.UTF-8
> +    export ANDROID_HOME=${androidSdk}/libexec/android-sdk

I've added some documentation about environment variables and Android Studio projects, and updated the example shell.nix to both not use a FHS environment and write out a local.properties file. See if that helps. Using that shell.nix from within an Android Studio project lets path configuration happen automatically now.
