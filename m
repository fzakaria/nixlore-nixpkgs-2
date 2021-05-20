From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: support for webrtc pipewire (needed for wayland native screen sharing support)
Date: Thu, 20 May 2021 06:00:31 +0000
Message-ID: <123724.rc635788583@nixpkgs.nixlore.dev>
In-Reply-To: <123724.rc635615059@nixpkgs.nixlore.dev>
References: <123724@nixpkgs.nixlore.dev> <123724.rc635615059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123724#discussion_r635788583
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -112,12 +112,18 @@ in mkDerivationWith python3Packages.buildPythonApplication rec {
> [...]
> +  in
> +    ''
>      makeWrapperArgs+=(
>        "''${gappsWrapperArgs[@]}"
>        "''${qtWrapperArgs[@]}"
>        --add-flags '--backend ${backend}'
>        --set QUTE_QTWEBENGINE_VERSION_OVERRIDE "${lib.getVersion qtwebengine}"
> +      ${if backend == "webengine" then

Fixed.
