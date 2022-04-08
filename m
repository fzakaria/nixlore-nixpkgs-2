From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: handle packages with extra requirements
Date: Fri, 08 Apr 2022 01:50:30 +0000
Message-ID: <167630.rc845677758@nixpkgs.nixlore.dev>
In-Reply-To: <167630.patch.83f634c4e4a3@nixpkgs.nixlore.dev>
References: <167630@nixpkgs.nixlore.dev> <167630.patch.83f634c4e4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167630#discussion_r845677758
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/androidtv/default.nix b/pkgs/development/python-modules/androidtv/default.nix
> @@ -25,14 +25,24 @@ buildPythonPackage rec {
> [...]
>  
> +  passthru.extras-require = {
> +    async = [
> +      aiofiles
> +    ];
> +    usb = [
> +      adb-shell.extras-require.usb
> +    ];

```suggestion
    inherit (adb-shell.extras-require) usb;
```
