From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carla: Fix NSM compatibility
Date: Mon, 29 Mar 2021 09:07:11 +0000
Message-ID: <117880.rc603129528@nixpkgs.nixlore.dev>
In-Reply-To: <117880.rc602938093@nixpkgs.nixlore.dev>
References: <117880@nixpkgs.nixlore.dev> <117880.rc602938093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117880#discussion_r603129528
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
> @@ -67,6 +67,11 @@ stdenv.mkDerivation rec {
>          --prefix PATH : "$program_PATH:${which}/bin" \
>          --set PYTHONNOUSERSITE true
>      done
> +
> +    # Hardcode --with-appname argument to `carla` since python wrapper is being wrapped again by QT wrapper.

I suggest you use `buildPythonApplication` and set
```
preFixup = ''
  makeWrapperArgs+=("''${qtWrapperArgs[@]}")
'';
```
