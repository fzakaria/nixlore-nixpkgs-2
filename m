From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add optional libdbusmenu-glib support
Date: Sun, 23 Aug 2020 10:34:05 +0000
Message-ID: <96078.rc475202538@nixpkgs.nixlore.dev>
In-Reply-To: <96078.patch.0fec62c13b39@nixpkgs.nixlore.dev>
References: <96078@nixpkgs.nixlore.dev> <96078.patch.0fec62c13b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96078#discussion_r475202538
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -8,6 +8,8 @@
>  , hunspellDicts, spellcheckerLanguage ? null # E.g. "de_DE"
>  # For a full list of available languages:
>  # $ cat pkgs/development/libraries/hunspell/dictionaries.nix | grep "dictFileName =" | awk '{ print $3 }'
> +# Add support for libdbusmenu-glib if needed
> +, libdbusmenu-glib, enableLibdbusmenuSupport ? false

```suggestion
# Optional menu bar support for Unity (Ubuntu):
, libdbusmenuSupport ? false, libdbusmenu
```

That formatting is more common for Nixpkgs and libdbusmenu-glib is an alias:
(pkgs/top-level/aliases.nix:  libdbusmenu-glib = libdbusmenu; # added 2018-05-01)
