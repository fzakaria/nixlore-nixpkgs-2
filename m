From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: fix runtime error and bump to 2020.1225.0
Date: Fri, 25 Dec 2020 22:27:59 +0000
Message-ID: <106377.rc548917553@nixpkgs.nixlore.dev>
In-Reply-To: <106377.rc548741196@nixpkgs.nixlore.dev>
References: <106377@nixpkgs.nixlore.dev> <106377.rc548741196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106377#discussion_r548917553
X-GitHub-Login: thiagokokada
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

> I'm not sure how to make an enable-by-default optional flag. Maybe check an environment variable like OSU_NO_DEFAULT_FLAGS?

I was thinking something like this:
https://github.com/NixOS/nixpkgs/blob/b83e5dbc3cd164481cb556e6a5d1c0451d8bd950/pkgs/servers/http/unit/default.nix#L47-L57

So we could have a flag, `withTk`, that when set would do something like this:

```nix
# Pseudo-code, I think string concat uses another operator
''
    makeWrapper $out/lib/osu/osu\! $out/bin/osu\! \
      --set DOTNET_ROOT "${dotnet-netcore}" \
      --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeDeps}" \
" ++ with optional withTk "--add-flags --tk"
```

But well, if it is working with SDL2 now I don't see a reason to complicate.
