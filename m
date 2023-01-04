From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: start app in background
Date: Wed, 04 Jan 2023 02:16:39 +0000
Message-ID: <208948.rc1061088676@nixpkgs.nixlore.dev>
In-Reply-To: <208948.patch.3da1beee6676@nixpkgs.nixlore.dev>
References: <208948@nixpkgs.nixlore.dev> <208948.patch.3da1beee6676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208948#discussion_r1061088676
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
> @@ -155,9 +155,12 @@ stdenv.mkDerivation rec {
> [...]
>  
> -    # Fix the desktop link
> +    # Fix the desktop link - start and remain in background
>      substituteInPlace $out/share/applications/${pname}.desktop \
> -      --replace "/opt/${dir}/${pname}" $out/bin/${pname}
> +      --replace "/opt/${dir}/${pname}" "$out/bin/${pname} --start-in-tray"
> +    # Fix end of command - redirect stdout to /dev/zero to avoid crash while running in background
> +    substituteInPlace $out/share/applications/signal-desktop.desktop \

```suggestion
    substituteInPlace $out/share/applications/${pname}.desktop \
```
