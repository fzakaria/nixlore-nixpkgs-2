From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: unstable-2022-09-06 -> unstable-2023-03-31
Date: Tue, 31 Jan 2023 11:10:28 +0000
Message-ID: <213619.rc1091778290@nixpkgs.nixlore.dev>
In-Reply-To: <213619.rc1091226310@nixpkgs.nixlore.dev>
References: <213619@nixpkgs.nixlore.dev> <213619.rc1091226310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213619#discussion_r1091778290
X-GitHub-Login: Zahrun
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

If you install the latte-dock version currently available in the Nix repo, you will see that clicking on an app icon in the dock will not do anything, which is kind of a core feature that it should open an app or show the window when clicking on an app. I described the issue here: https://github.com/NixOS/nixpkgs/issues/212828. The problem is that latte-dock is trying to detect the plasmashell version by parsing the output of `plasmashell -v` at run time. I tried to wrap plasma-workspace with latte-dock but to not avail, I think due to plasmashell segfaulting on nixos:
```
[aroun@nixos:~]$ plasmashell -v
plasmashell 5.26.4
Segmentation fault (core dumped)
```
So I wrapped kde-cli-tools instead, and added the /0002-Detect-kde-version.patch to replace `plasmashell -v` by `kbroadcastnotification -v`, which does not segfault and results in fixing the issue of apps not opening. I also thought that maybe wrapping kde-cli-tools would be lighter than wrapping plasma-workspace.
```
[:~] % kbroadcastnotification -v
kbroadcastnotification 5.26.4
[:~] %
```
