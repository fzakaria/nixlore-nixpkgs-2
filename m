From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: fixing gui on tiling window managers
Date: Tue, 12 Apr 2022 20:32:44 +0000
Message-ID: <168391.rc848845481@nixpkgs.nixlore.dev>
In-Reply-To: <168391.patch.58b94a6eb0f3@nixpkgs.nixlore.dev>
References: <168391@nixpkgs.nixlore.dev> <168391.patch.58b94a6eb0f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168391#discussion_r848845481
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
> @@ -80,6 +81,7 @@ let
>          --set-default JAVA_HOME "$out/jre" \
>          --set ANDROID_EMULATOR_USE_SYSTEM_LIBS 1 \
>          --set QT_XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb" \
> +        ${lib.optionalString tiling_wm "--set _JAVA_AWT_WM_NONREPARENTING 1"} \

LGTM
