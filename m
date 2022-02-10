From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qFlipper: re-init at 0.8.2
Date: Thu, 10 Feb 2022 23:51:05 +0000
Message-ID: <159057.rc804248297@nixpkgs.nixlore.dev>
In-Reply-To: <159057.patch.23312fa24b56@nixpkgs.nixlore.dev>
References: <159057@nixpkgs.nixlore.dev> <159057.patch.23312fa24b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159057#discussion_r804248297
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qflipper/default.nix b/pkgs/tools/misc/qflipper/default.nix
> @@ -1,31 +1,113 @@
> [...]
> +    mkdir -p $out/bin
> +  '' + (
> +    if stdenv.isLinux then ''
> +      cp qFlipper $out/bin
> +    '' else ''
> +      cp qFlipper.app/Contents/MacOS/qFlipper $out/bin
> +    ''
> +  ) + ''

```suggestion
    ${lib.optionalString stdenv.isLinux ''
      install -Dm755 qFlipper $out/bin/qFlipper
    ''}
    ${lib.optionalString stdenv.isDarwin ''
      install -Dm755 qFlipper.app/Contents/MacOS/qFlipper $out/bin/qFlipper
    ''}
```
Looks a bit cleaner I think, and sets the permissions just in case.
