From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 15 Jan 2024 10:33:45 +0000
Message-ID: <133542.rc1452203176@nixpkgs.nixlore.dev>
In-Reply-To: <133542.patch.764d15f59f3f@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.patch.764d15f59f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r1452203176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,100 +1,96 @@
> [...]
> +, libgpg-error, libassuan, libsForQt5
>  , ncurses, gtk2, gcr
> -, withLibsecret ? true, libsecret
> -, enabledFlavors ? [ "curses" "tty" "gtk2" "emacs" ]
> -  ++ lib.optionals stdenv.isLinux [ "gnome3" ]
> -  ++ lib.optionals (!stdenv.isDarwin) [ "qt" ]
> +, withLibcap ? !stdenv.isDarwin, libcap ? null
> +, withLibsecret ? true, libsecret ? null

```suggestion
, withLibcap ? !stdenv.isDarwin, libcap
, withLibsecret ? true, libsecret
```
that is not required and overwriting packages with null is very discouraged
