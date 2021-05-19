From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: support for webrtc pipewire (needed for wayland native screen sharing support)
Date: Wed, 19 May 2021 22:03:06 +0000
Message-ID: <123724.rc635614137@nixpkgs.nixlore.dev>
In-Reply-To: <123724.patch.7a714e8ed294@nixpkgs.nixlore.dev>
References: <123724@nixpkgs.nixlore.dev> <123724.patch.7a714e8ed294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123724#discussion_r635614137
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -140,7 +141,7 @@ qtModule {
>      fi
>    '';
>  
> -  qmakeFlags = [ "--" "-system-ffmpeg" ]
> +  qmakeFlags = [ "--" "-system-ffmpeg" "-webengine-webrtc-pipewire"]

```suggestion
  qmakeFlags = [ "--" "-system-ffmpeg" ]
    ++ optional stdenv.isLinux "-webengine-webrtc-pipewire"
```
