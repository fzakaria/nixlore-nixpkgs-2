From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tdesktop: 2.7.1 -> 2.7.4
Date: Wed, 28 Apr 2021 22:48:43 +0000
Message-ID: <120994.rc622617424@nixpkgs.nixlore.dev>
In-Reply-To: <120994.patch.8aabd8e0d59d@nixpkgs.nixlore.dev>
References: <120994@nixpkgs.nixlore.dev> <120994.patch.8aabd8e0d59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120994#discussion_r622617424
X-GitHub-Login: SuperSandro2000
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

Why isn't patches here used?
