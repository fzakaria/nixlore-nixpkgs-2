From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kobodeluxe: fix game being stuck in the pause state
Date: Mon, 17 Apr 2023 09:30:03 +0000
Message-ID: <226299.rc1168424120@nixpkgs.nixlore.dev>
In-Reply-To: <226299.patch.93caf78c6977@nixpkgs.nixlore.dev>
References: <226299@nixpkgs.nixlore.dev> <226299.patch.93caf78c6977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226299#discussion_r1168424120
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/kobodeluxe/default.nix b/pkgs/games/kobodeluxe/default.nix
> @@ -9,11 +9,22 @@ stdenv.mkDerivation rec {
> [...]
>    prePatch = ''
>      sed -e 's/char \*tok/const char \*tok/' -i graphics/window.cpp
>    '';
>  
> +  preConfigure = ''
> +    substituteInPlace ./configure --replace "CONFIGDIR='HOME>>'" "CONFIGDIR='HOME>>/.config/${pname}/'";
> +  '';
> +

```Suggestion
```

Adding the scores flag should work around the issue already, will it not?
