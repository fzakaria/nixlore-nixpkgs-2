From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepgit: init at 4.3
Date: Wed, 04 Jan 2023 02:38:43 +0000
Message-ID: <207812.rc1061095387@nixpkgs.nixlore.dev>
In-Reply-To: <207812.rc1061003402@nixpkgs.nixlore.dev>
References: <207812@nixpkgs.nixlore.dev> <207812.rc1061003402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207812#discussion_r1061095387
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/deepgit/default.nix b/pkgs/applications/version-management/deepgit/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    gnome.adwaita-icon-theme
> +    gtk3
> +    jre
> +  ];
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ glib gtk3 ]}

I was largely mirroring what was done in `pkgs.smartgithg`, at @hab25's suggestion; I am happy to apply a patch to this, if you feel that this is messy or bad form, but I am unclear what the alternative would look like
