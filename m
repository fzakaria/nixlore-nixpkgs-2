From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roomeqwizard: 5.20.5 -> 5.20.13
Date: Fri, 30 Jun 2023 09:06:24 +0000
Message-ID: <239267.rc1247636617@nixpkgs.nixlore.dev>
In-Reply-To: <239267.patch.ece0da787830@nixpkgs.nixlore.dev>
References: <239267@nixpkgs.nixlore.dev> <239267.patch.ece0da787830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239267#discussion_r1247636617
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

If it doesn't improve the look & feel, should it be left here? This makes this package depend on `gnome-themes-extra` for no clear benefit.
