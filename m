From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tdesktop: 2.7.1 -> 2.7.4
Date: Thu, 29 Apr 2021 10:55:07 +0000
Message-ID: <120994.rc622940014@nixpkgs.nixlore.dev>
In-Reply-To: <120994.rc622617424@nixpkgs.nixlore.dev>
References: <120994@nixpkgs.nixlore.dev> <120994.rc622617424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120994#discussion_r622940014
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -20,27 +20,27 @@ with lib;
> [...]
> 
>    postPatch = ''
>      substituteInPlace Telegram/lib_spellcheck/spellcheck/platform/linux/linux_enchant.cpp \
>        --replace '"libenchant-2.so.2"' '"${enchant2}/lib/libenchant-2.so.2"'
>      substituteInPlace Telegram/CMakeLists.txt \
>        --replace '"''${TDESKTOP_LAUNCHER_BASENAME}.appdata.xml"' '"''${TDESKTOP_LAUNCHER_BASENAME}.metainfo.xml"'
> -    patch -d Telegram/ThirdParty/tgcalls/ -p1 < "${tgcalls-gcc10-fix}"
> +    patch -d Telegram/lib_webview -p1 < "${webviewPatch}"

Because we need the `-d Telegram/lib_webview`
