From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: 1.4.1 -> 1.4.9 and add Darwin support
Date: Sat, 01 Jan 2022 14:04:08 +0000
Message-ID: <148672.rc777111724@nixpkgs.nixlore.dev>
In-Reply-To: <148672.patch.1a8e99e7f84d@nixpkgs.nixlore.dev>
References: <148672@nixpkgs.nixlore.dev> <148672.patch.1a8e99e7f84d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148672#discussion_r777111724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -1,53 +1,230 @@
> [...]
> +    substituteInPlace Telegram/ThirdParty/libtgvoip/os/linux/AudioPulse.cpp \
> +      --replace '"libpulse.so.0"' '"${libpulseaudio}/lib/libpulse.so.0"'
> +    substituteInPlace Telegram/lib_webview/webview/platform/linux/webview_linux_webkit_gtk.cpp \
> +      --replace '"libwebkit2gtk-4.0.so.37"' '"${webkitgtk}/lib/libwebkit2gtk-4.0.so.37"'
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace Telegram/CMakeLists.txt \
> +      --replace 'COMMAND iconutil' 'COMMAND png2icns'
>      substituteInPlace Telegram/CMakeLists.txt \

```suggestion
    substituteInPlace Telegram/CMakeLists.txt \
      --replace 'COMMAND iconutil' 'COMMAND png2icns' \
```
