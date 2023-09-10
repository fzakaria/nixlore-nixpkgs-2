From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libation: init at 11.1.0
Date: Sun, 10 Sep 2023 21:55:39 +0000
Message-ID: <252999.rc1320867462@nixpkgs.nixlore.dev>
In-Reply-To: <252999.rc1314345672@nixpkgs.nixlore.dev>
References: <252999@nixpkgs.nixlore.dev> <252999.rc1314345672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252999#discussion_r1320867462
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/libation/default.nix b/pkgs/applications/misc/libation/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    libXext
> +    libXrandr
> +    fontconfig
> +    glew
> +
> +    # For file dialog
> +    gtk3
> +    gdk-pixbuf

It turns out `gdk-pixbuf` wasn't really needed.
`gtk3` is used when displaying the file dialog. `gtk3`'s schemas are added already by the `wrapGAppsHook`, so this is only to add to the `LD_LIBRARY_PATH`. I've seen most other dotnet packages use `gtk3` in their `runtimeDeps`, and it worked here. If not specified, the program crashes when trying to open a file dialog.
