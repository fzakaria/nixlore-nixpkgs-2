From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sun, 06 Dec 2020 21:26:24 +0000
Message-ID: <89775.rc537127037@nixpkgs.nixlore.dev>
In-Reply-To: <89775.rc537020362@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.rc537020362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r537127037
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

Did you run android-studio from within the nix-shell? In my case, running Android Studio for the first time automatically populated the Android SDK path.

On another note, ANDROID_HOME is deprecated, so I've switched to ANDROID_SDK_ROOT in the example nix-shell.
