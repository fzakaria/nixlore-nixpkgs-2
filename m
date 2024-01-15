From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 15 Jan 2024 10:38:16 +0000
Message-ID: <133542.rc1452208387@nixpkgs.nixlore.dev>
In-Reply-To: <133542.patch.764d15f59f3f@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.patch.764d15f59f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r1452208387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,100 +1,96 @@
> [...]
> -    maintainers = with maintainers; [ ttuegel fpletz ];
> -  };
> +{
> +  curses = buildPinentry "curses" [ "curses" "tty" ];
> +  gtk2 = buildPinentry "gtk2" [ "gtk2" "curses" "tty" ];
> +  gnome3 = buildPinentry "gnome3" [ "gnome3" "curses" "tty" ];
> +  qt = buildPinentry "qt" [ "qt" "curses" "tty" ];
> +  all = buildPinentry "all" (lib.attrNames flavorInfo);

We should clarify if this is even working correctly which I am at this point not sure about.

https://github.com/NixOS/nixpkgs/pull/277221#discussion_r1441098029

https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334303343
