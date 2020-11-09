From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: Add AppArmor support
Date: Mon, 09 Nov 2020 02:03:43 +0000
Message-ID: <102537.rc519516520@nixpkgs.nixlore.dev>
In-Reply-To: <102537.patch.060d20de2415@nixpkgs.nixlore.dev>
References: <102537@nixpkgs.nixlore.dev> <102537.patch.060d20de2415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102537#discussion_r519516520
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -60,7 +61,8 @@ stdenv.mkDerivation rec {
>    ];
>  
>    buildInputs =
> -    lib.optionals x11Support [
> +    [ libapparmor ]

we seem to be getting an eval issue due to this being added unconditionally 
```
Failed to evaluate libapparmor-2.13.4: «unsupported»: is not supported on ‘x86_64-darwin’
```

you should probably do `!stdenv.isDarwin`
