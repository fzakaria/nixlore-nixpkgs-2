From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtmultimedia: restrict libpulseaudio to linux
Date: Tue, 19 Apr 2022 15:32:47 +0000
Message-ID: <169336.rc853214896@nixpkgs.nixlore.dev>
In-Reply-To: <169336.patch.85020dcbda5e@nixpkgs.nixlore.dev>
References: <169336@nixpkgs.nixlore.dev> <169336.patch.85020dcbda5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169336#discussion_r853214896
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
> @@ -15,8 +15,8 @@ qtModule {
>    pname = "qtmultimedia";
>    qtInputs = [ qtbase qtdeclarative ];
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ gstreamer gst-plugins-base libpulseaudio ]
> -    ++ lib.optional (stdenv.isLinux) alsa-lib
> +  buildInputs = [ gstreamer gst-plugins-base ]
> +    ++ lib.optionals stdenv.isLinux [ alsa-lib libpulseaudio ]

Preserving the order of arguments is necessary to avoid a mass rebuild.

```suggestion
    ++ lib.optionals stdenv.isLinux [ libpulseaudio alsa-lib ]
```
