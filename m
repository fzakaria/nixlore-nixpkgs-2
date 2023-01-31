From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: unstable-2022-09-06 -> unstable-2023-03-31
Date: Tue, 31 Jan 2023 22:00:40 +0000
Message-ID: <213619.rc1092527854@nixpkgs.nixlore.dev>
In-Reply-To: <213619.rc1091226310@nixpkgs.nixlore.dev>
References: <213619@nixpkgs.nixlore.dev> <213619.rc1091226310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213619#discussion_r1092527854
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/latte-dock/default.nix b/pkgs/applications/misc/latte-dock/default.nix
> @@ -1,30 +1,32 @@
> [...]
>      ./0001-Disable-autostart.patch
> +    ./0002-Detect-kde-version.patch
>    ];
>  
>    postInstall = ''
>      mkdir -p $out/etc/xdg/autostart
>      cp $out/share/applications/org.kde.latte-dock.desktop $out/etc/xdg/autostart
> +    wrapProgram $out/bin/latte-dock --prefix PATH : ${lib.makeBinPath [ kde-cli-tools ]}

Why was it checking `plasmashell` in the first place? Do you think someone just picked a random KDE thing, or is there a reason why they picked `plasmashell` and not e.g. `kbroadcastnotification`?
