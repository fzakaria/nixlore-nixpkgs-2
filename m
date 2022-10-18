From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Tue, 18 Oct 2022 22:52:46 +0000
Message-ID: <196290.rc998780240@nixpkgs.nixlore.dev>
In-Reply-To: <196290.patch.67929885e809@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev> <196290.patch.67929885e809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#discussion_r998780240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -156,16 +156,16 @@ stdenv.mkDerivation rec {
>      # wscript does not install these for some reason
>      install -vDm 644 "build/gtk2_ardour/ardour.xml" \
>        -t "$out/share/mime/packages"
> -    install -vDm 644 "build/gtk2_ardour/ardour6.desktop" \
> +    install -vDm 644 "build/gtk2_ardour/ardour7.desktop" \

```suggestion
    install -vDm 644 "build/gtk2_ardour/ardour${lib.versions.major version}.desktop" \
```
and for the others
