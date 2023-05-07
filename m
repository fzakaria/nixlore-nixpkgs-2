From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: fix missing gsettings-schemas dependency
Date: Sun, 07 May 2023 19:56:06 +0000
Message-ID: <230375.rc1186906121@nixpkgs.nixlore.dev>
In-Reply-To: <230375.rc1186884107@nixpkgs.nixlore.dev>
References: <230375@nixpkgs.nixlore.dev> <230375.rc1186884107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230375#discussion_r1186906121
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
> @@ -76,6 +76,12 @@ let
>      # XDG_DATA_DIRS is used by pressure-vessel (steam proton) and vulkan loaders to find the corresponding icd
>      export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}/run/opengl-driver/share:/run/opengl-driver-32/share
> 
> +    # Following XDG spec [1], XDG_DATA_DIRS should default to "/usr/local/share:/usr/share".
> +    # In nix, it is commonly set without containing these values, so we add them as fallback.
> +    #
> +    # [1] <https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html>
> +    export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}/usr/local/share:/usr/share

I don't understand how I could import that logic here without code duplication, since we don't have an executable, and `addValue()` is private.
Also, if what we are trying to achieve is "Add fallback values if they don't exist", we cannot use `addValue()` because it may change the order of values:

```sh
$ export XDG_DATA_DIRS="/usr/share:$HOME/my-data-dir-with-buggy-stuff"
$ steam-run bash
$ echo $XDG_DATA_DIRS
"$HOME/my-data-dir-with-buggy-stuff:/usr/share"
```

Maybe something like this would not be too bad to include inline?

```sh
case ":$XDG_DATA_DIRS:" in
  *:/usr/share:*) ;;
  *) export XDG_DATA_DIRS="$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}/usr/share" ;;
esac
```
