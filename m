From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Mon, 21 Feb 2022 20:25:40 +0000
Message-ID: <160972.rc811411336@nixpkgs.nixlore.dev>
In-Reply-To: <160972.patch.2f60ccf7e354@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev> <160972.patch.2f60ccf7e354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#discussion_r811411336
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -47,16 +55,22 @@ stdenv.mkDerivation rec {
>    ];
>  
>    buildInputs = [
> -    wayland libxkbcommon pcre json_c dbus libevdev
> +    wayland libxkbcommon pcre json_c ]
> +  ++ lib.optionals dbusSupport [ dbus ]

This makes sense to keep this a refactoring but for better readability I'd prefer to add this at the end instead of splitting up the list.
