From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notify-py: hardcode paths to aplay and notify-send
Date: Mon, 14 Jun 2021 01:41:20 +0000
Message-ID: <126478.rc650609122@nixpkgs.nixlore.dev>
In-Reply-To: <126478.patch.b633a6d1f72a@nixpkgs.nixlore.dev>
References: <126478@nixpkgs.nixlore.dev> <126478.patch.b633a6d1f72a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126478#discussion_r650609122
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jeepney/default.nix b/pkgs/development/python-modules/jeepney/default.nix
> @@ -2,40 +2,56 @@
> [...]
>      trio
>    ];
>  
>    checkPhase = ''
> -    pytest
> +    runHook preCheck
> +
> +    dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf -- pytest

didn't know about this, nice
