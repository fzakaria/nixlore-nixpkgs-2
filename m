From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: support for webrtc pipewire (needed for wayland native screen sharing support)
Date: Wed, 19 May 2021 22:05:21 +0000
Message-ID: <123724.rc635615059@nixpkgs.nixlore.dev>
In-Reply-To: <123724.patch.602a6372a56d@nixpkgs.nixlore.dev>
References: <123724@nixpkgs.nixlore.dev> <123724.patch.602a6372a56d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123724#discussion_r635615059
X-GitHub-Login: veprbl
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

```suggestion
      ${lib.optionalString (!stdenv.isDarwin) && (backend == "webengine") ''--prefix LD_LIBRARY_PATH : ${libPath}''}
```
