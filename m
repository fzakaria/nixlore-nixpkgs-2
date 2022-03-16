From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `tdesktop-beta`: init at 3.6.0 & `tdesktop`: fix executable path for shortcuts
Date: Wed, 16 Mar 2022 18:13:46 +0000
Message-ID: <163705.rc828312873@nixpkgs.nixlore.dev>
In-Reply-To: <163705.patch.7479e7e87741@nixpkgs.nixlore.dev>
References: <163705@nixpkgs.nixlore.dev> <163705.patch.7479e7e87741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163705#discussion_r828312873
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/generic.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/generic.nix
> @@ -0,0 +1,198 @@
> [...]
> +    substituteInPlace Telegram/ThirdParty/libtgvoip/os/linux/AudioPulse.cpp \
> +      --replace '"libpulse.so.0"' '"${libpulseaudio}/lib/libpulse.so.0"'
> +    substituteInPlace Telegram/lib_webview/webview/platform/linux/webview_linux_webkit_gtk.cpp \
> +      --replace '"libwebkit2gtk-4.0.so.37"' '"${webkitgtk}/lib/libwebkit2gtk-4.0.so.37"'
> +    substituteInPlace Telegram/SourceFiles/core/application.cpp \
> +      --replace "cExeDir() + cExeName()" '"telegram-desktop"'
> +    substituteInPlace Telegram/SourceFiles/platform/linux/specific_linux.cpp \
> +      --replace "cExeDir() + cExeName()" '"telegram-desktop"'

Can you please explain in more detail, what exactly these lines fix, and add relevant comment?
