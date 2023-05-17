From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpsoffice: don't need wrapGAppsHook nor wrapQtAppsHook & use autoPatchelfIgnoreMissingDeps
Date: Wed, 17 May 2023 06:10:01 +0000
Message-ID: <232244.c1550794369@nixpkgs.nixlore.dev>
In-Reply-To: <232244@nixpkgs.nixlore.dev>
References: <232244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232244#issuecomment-1550794369
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried removing `libxslt`, `gdk-pixbuf`, `xorg.libXrandr`, `xorg.libXcomposite`, `cups` and `pango` from `buildInputs`, and it builds successfully and works well under my basic tests. Are they necessary for some reason?

They are determined to be required by `autoPatchelfHook`，it should be other dependencies (probability is qtbase and gtk3 
) propagate them，so they are still in the build environment while removed from buildInputs

I'm not against removing them but keeping them should be ok
