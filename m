From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.typing-booster: 2.7.5 -> 2.19.10
Date: Thu, 15 Dec 2022 13:51:48 +0000
Message-ID: <206250.rc1049663769@nixpkgs.nixlore.dev>
In-Reply-To: <206250.patch.b5d5d71a456a@nixpkgs.nixlore.dev>
References: <206250@nixpkgs.nixlore.dev> <206250.patch.b5d5d71a456a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206250#discussion_r1049663769
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/wrapper.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/wrapper.nix
> @@ -1,14 +1,10 @@
> [...]
>  let
>  
> -  hunspellDirs = with lib; makeSearchPath ":" (flatten (forEach langs (lang: [
> -    "${hunspellDicts.${lang}}/share/hunspell"
> -    "${hunspellDicts.${lang}}/share/myspell"
> -    "${hunspellDicts.${lang}}/share/myspell/dicts"
> -  ])));
> +  hunspellDirs = lib.makeSearchPath "share/hunspell" (lib.attrVals langs hunspellDicts);

The `myspell` directories are [symlinks](https://github.com/NixOS/nixpkgs/blob/0f5996b524c91677891a432cc99c7567c7c402b1/pkgs/development/libraries/hunspell/dictionaries.nix#L17-L20) to `hunspell`.
