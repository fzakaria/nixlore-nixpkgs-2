From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Tue, 19 Oct 2021 12:22:02 +0000
Message-ID: <141264.rc731806403@nixpkgs.nixlore.dev>
In-Reply-To: <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r731806403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/daemon.nix b/pkgs/applications/networking/instant-messengers/jami/daemon.nix
> @@ -0,0 +1,120 @@
> [...]
> +      patch-src = src + "/daemon/contrib/src/ffmpeg/";
> +    in
> +    {
> +      patches = old.patches ++ (map (x: patch-src + x) (readLinesToList ./config/ffmpeg_patches));
> +      configureFlags = with lib; with stdenv; old.configureFlags
> +        ++ (readLinesToList ./config/ffmpeg_args_common)
> +        ++ optionals isLinux (readLinesToList ./config/ffmpeg_args_linux)
> +        ++ optionals (isx86_32 || isx86_64) (readLinesToList ./config/ffmpeg_args_x86);

```suggestion
      configureFlags = old.configureFlags
        ++ (lib.readLinesToList ./config/ffmpeg_args_common)
        ++ lib.optionals isLinux (readLinesToList ./config/ffmpeg_args_linux)
        ++ lib.optionals (stdenv.isx86_32 || stdenv.isx86_64) (lib.readLinesToList ./config/ffmpeg_args_x86);
```
using with makes the code harder to understand. I don't think we really need it here.
