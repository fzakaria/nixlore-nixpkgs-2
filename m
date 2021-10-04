From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vscode-extensions: 2021-10-02
Date: Mon, 04 Oct 2021 02:30:02 +0000
Message-ID: <140326.rc720997665@nixpkgs.nixlore.dev>
In-Reply-To: <140326.rc720996970@nixpkgs.nixlore.dev>
References: <140326@nixpkgs.nixlore.dev> <140326.rc720996970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140326#discussion_r720997665
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/wakatime/default.nix b/pkgs/misc/vscode-extensions/wakatime/default.nix
> @@ -8,23 +8,15 @@ in
> [...]
> -      sha256 = "0sm2fr9zbk1759r52dpnz9r7xbvxladlpinlf2i0hyaa06bhp3b1";
> +      version = "17.0.8";
> +      sha256 = "0bwnwnmkiv298d1fbd6i20c2k1s8lymhzmawva4zn6dckimllkd8";
>      };
>  
> -    postPatch = ''
> -      mkdir wakatime-cli
> -      ln -s ${wakatime}/bin/wakatime ./wakatime-cli/wakatime-cli

I would assume that the extension won't be functional as long as the `wakeatime` is not in `PATH`, right? I might be a good idea to provide nixpkgs's wakeatime as the default `wakeatime` exe if possible when none is explicitly specified via settings.
