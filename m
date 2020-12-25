From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: fix runtime error and bump to 2020.1225.0
Date: Fri, 25 Dec 2020 12:56:30 +0000
Message-ID: <106377.rc548869214@nixpkgs.nixlore.dev>
In-Reply-To: <106377.rc548741196@nixpkgs.nixlore.dev>
References: <106377@nixpkgs.nixlore.dev> <106377.rc548741196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106377#discussion_r548869214
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
> @@ -69,14 +70,14 @@ in stdenv.mkDerivation rec {
> [...]
> -    shopt -s extglob
> -    rm -r $out/lib/osu/runtimes/!(${runtimeId})
>  
>      makeWrapper $out/lib/osu/osu\! $out/bin/osu\! \
>        --set DOTNET_ROOT "${dotnet-netcore}" \
> -      --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeDeps}"
> +      --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeDeps}" \
> +      --add-flags --tk # FIXME: Default SDL2 has cursor issues.

@thiagokokada 
> Can we make this flag optional (with default to true)?

I'm not sure how to make an enable-by-default optional flag. Maybe check an environment variable like `OSU_NO_DEFAULT_FLAGS`?

> Are you using a Wayland desktop?

No. I'm using KDE with almost default settings (X currently).
```nix
  services.xserver = {
    enable = true;
    layout = "us";
    dpi = 144;
    desktopManager.plasma5.enable = true;
    displayManager.sddm.enable = true;
  };
```
