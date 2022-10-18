From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update ayatana-ido, libayatana-indicator, libayatana-appindicator
Date: Tue, 18 Oct 2022 21:46:30 +0000
Message-ID: <196581.rc998740370@nixpkgs.nixlore.dev>
In-Reply-To: <196581.rc998722762@nixpkgs.nixlore.dev>
References: <196581@nixpkgs.nixlore.dev> <196581.rc998722762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196581#discussion_r998740370
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libayatana-appindicator/default.nix b/pkgs/development/libraries/libayatana-appindicator/default.nix
> @@ -1,40 +1,34 @@
> [...]
> -    lib.optional (gtkVersion == "2") libayatana-indicator-gtk2
> -    ++ lib.optional (gtkVersion == "3") libayatana-indicator-gtk3;
> +  buildInputs = [ gtk3 ];
>  
> -  propagatedBuildInputs =
> -    lib.optionals (gtkVersion == "2") [ gtk2 libdbusmenu-gtk2 ]
> -    ++ lib.optionals (gtkVersion == "3") [ gtk3 libdbusmenu-gtk3 ];
> +  propagatedBuildInputs = [ libayatana-indicator libdbusmenu-gtk3 ];

Will look at that in a separate PR
