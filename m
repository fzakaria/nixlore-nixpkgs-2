From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Mon, 21 Feb 2022 22:13:33 +0000
Message-ID: <160972.rc811453278@nixpkgs.nixlore.dev>
In-Reply-To: <160972.rc811411336@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev> <160972.rc811411336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#discussion_r811453278
X-GitHub-Login: ghost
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

My instinct is generally to maintain the ordering of the buildInputs in the default case, to avoid changing the derivation-hash and therefore triggering unnecessary rebuilds for people who do not customize the value of `dbusSupport`.

I guess in this case it doesn't matter much since very few packages depend on `sway`.  I've implemented your recommendation and will push a new commit in a moment.
