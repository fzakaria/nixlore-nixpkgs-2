From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roomeqwizard: 5.20.5 -> 5.20.13
Date: Fri, 30 Jun 2023 09:54:35 +0000
Message-ID: <239267.rc1247684351@nixpkgs.nixlore.dev>
In-Reply-To: <239267.rc1247636617@nixpkgs.nixlore.dev>
References: <239267@nixpkgs.nixlore.dev> <239267.rc1247636617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239267#discussion_r1247684351
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/roomeqwizard/default.nix b/pkgs/applications/audio/roomeqwizard/default.nix
> @@ -69,13 +71,17 @@ stdenv.mkDerivation rec {
> [...]
>      runHook preInstall
>  
>      mkdir -p $out/bin $out/lib/udev/rules.d $out/share/icons/hicolor/256x256/apps
>      makeWrapper $out/share/roomeqwizard/roomeqwizard $out/bin/roomeqwizard \
>        --set INSTALL4J_JAVA_HOME_OVERRIDE ${jdk8} \
> -      --prefix PATH : ${lib.makeBinPath [ coreutils gnused gawk ]}
> +      --prefix PATH : ${lib.makeBinPath [ coreutils gnused gawk ]} \
> +      --prefix GTK_PATH : "${gnome-themes-extra}/lib/gtk-2.0"

This is the closure size on your first commit (update):
```
/nix/store/p8ygbc0chc6c9a96p02a1f6dii01qsr5-roomeqwizard-5.20.13	252.3M
```

on second (+fontconfig):
```
/nix/store/x36f1qmj5lz5d6bd10lg2c3pxd4xka8g-roomeqwizard-5.20.13	252.3M
```

on third (update+fontconfig+gtk):
```
/nix/store/5k7q2lk53jy037sq20ndn2ndckcjfirn-roomeqwizard-5.20.13	352.3M
```

I find it debatable to have 100M more in closure size to solve a warning. Especially if you don't care about the theme (not using Gnome and even more on MacOS).
