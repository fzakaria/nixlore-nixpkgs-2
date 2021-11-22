From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: inherit meta from mpv-unwrapped
Date: Mon, 22 Nov 2021 15:19:39 +0000
Message-ID: <147003.rc754378429@nixpkgs.nixlore.dev>
In-Reply-To: <147003.patch.5c706a49a629@nixpkgs.nixlore.dev>
References: <147003@nixpkgs.nixlore.dev> <147003.patch.5c706a49a629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147003#discussion_r754378429
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/wrapper.nix b/pkgs/applications/video/mpv/wrapper.nix
> @@ -80,7 +80,7 @@ let
>          makeWrapper "${mpv}/Applications/mpv.app/Contents/MacOS/mpv" "$out/Applications/mpv.app/Contents/MacOS/mpv" ${mostMakeWrapperArgs}
>        '';
>  
> -      meta.mainProgram = "mpv";
> +      meta = mpv.meta // { mainProgram = "mpv"; };

It seems that you can't simply do this because:

```
evaluation aborted with the following error message: 'Failed to evaluate mpv-with-scripts-0.34.0: «broken-outputs»: has invalid meta.outputsToInstall'
```

Probably inheriting the metas from `mpv` is better:
```suggestion
      meta = {
        inherit (mpv.meta) homepage description longDescription maintainers;
        mainProgram = "mpv";
      };
```

I explicitly didn't inherit `license` or `platforms` since it doesn't make too much sense in a wrapper context.
