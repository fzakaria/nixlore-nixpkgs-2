From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lapce: 0.1.2 -> unstable-2022-09-21
Date: Wed, 21 Sep 2022 06:09:34 +0000
Message-ID: <192163.c1253248807@nixpkgs.nixlore.dev>
In-Reply-To: <192163@nixpkgs.nixlore.dev>
References: <192163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192163#issuecomment-1253248807
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also it may be better to use
> 
> ```
> nativeBuildInputs = [
>  cmake
>  pkg-config
>  perl
>  copyDesktopItems
> 
>  wrapGAppsHook # FIX: No GSettings schemas are installed on the system
>  gobject-introspection
>  ];
> ```
> 
> then `wrapProgram $out/bin/lapce \ --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/"` is not needed.

Tried this and it works. I've pushed the changes, also now we will use .patch instead of retrieving it using URL. @0x715C
