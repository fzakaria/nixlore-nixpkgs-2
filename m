From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Sun, 20 Nov 2022 12:08:34 +0000
Message-ID: <202015.rc1027278462@nixpkgs.nixlore.dev>
In-Reply-To: <202015.patch.c0d8c84f4024@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.patch.c0d8c84f4024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1027278462
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -52,6 +53,7 @@ let
>          withGtk3 = true;
>          inherit (srcs.qtbase) src version;
>          inherit bison cups harfbuzz libGL dconf gtk3 developerBuild cmake;
> +        inherit (darwin.apple_sdk.frameworks) AGL AVFoundation GSS MetalKit;

```suggestion
        inherit (darwin.apple_sdk_11_0.frameworks) AGL AVFoundation GSS MetalKit;
```
