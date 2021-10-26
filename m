From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arcan updates
Date: Tue, 26 Oct 2021 23:37:09 +0000
Message-ID: <143042.rc736998294@nixpkgs.nixlore.dev>
In-Reply-To: <143042.patch.65e85478f3c8@nixpkgs.nixlore.dev>
References: <143042@nixpkgs.nixlore.dev> <143042.patch.65e85478f3c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143042#discussion_r736998294
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
> @@ -52,21 +52,23 @@ let
> [...]
> -    (
> -     cd $sourceRoot/external/git/
> -     cp -a ${letoram-openal-src}/ openal/
> -     chmod --recursive 744 openal/
> -    )
> +    pushd .
> +    
> +    cd $sourceRoot/external/git/

this should do the same thing

```suggestion
    pushd $sourceRoot/external/git/

```
