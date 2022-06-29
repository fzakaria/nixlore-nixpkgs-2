From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deadbeef 1.8.4 -> 1.9.1
Date: Wed, 29 Jun 2022 11:25:03 +0000
Message-ID: <173484.rc909512645@nixpkgs.nixlore.dev>
In-Reply-To: <173484.patch.b0f641840bfb@nixpkgs.nixlore.dev>
References: <173484@nixpkgs.nixlore.dev> <173484.patch.b0f641840bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173484#discussion_r909512645
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/default.nix b/pkgs/applications/audio/deadbeef/default.nix
> @@ -36,18 +37,21 @@
> [...]
> +    sha256 = "sha256-e3bAGpkRPIqVWl0nvSZ61JpIQZw24mqE9218SWHBCFo=";
>    };
>  
> -  buildInputs = with lib; [ jansson ]
> +  buildInputs = with lib; [ jansson swift-corelibs-libdispatch ]
>      ++ optional gtk2Support gtk2
>      ++ optionals gtk3Support [ gtk3 gsettings-desktop-schemas ]
>      ++ optional vorbisSupport libvorbis

Same with inputs.

```suggestion
  buildInputs = with lib; [
    jansson
    swift-corelibs-libdispatch
  ] ++ optionals gtk2Support [
    gtk2
  ] ++ optionals gtk3Support [
    gtk3
    gsettings-desktop-schemas
  ] ++ optionals vorbisSupport [
    libvorbis
  ]
```
