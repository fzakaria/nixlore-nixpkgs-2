From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quakespasm: add SDL2 support; add Darwin support
Date: Sun, 12 Sep 2021 12:19:36 +0000
Message-ID: <128669.rc706829243@nixpkgs.nixlore.dev>
In-Reply-To: <128669.patch.6ab2033765f4@nixpkgs.nixlore.dev>
References: <128669@nixpkgs.nixlore.dev> <128669.patch.6ab2033765f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128669#discussion_r706829243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/default.nix b/pkgs/games/quakespasm/default.nix
> @@ -1,5 +1,17 @@
> [...]
> +, useSDL2 ? stdenv.isDarwin # TODO: CoreAudio fails to initialize with SDL 1.x for some reason.
> +}@args:
>  
> +let
> +  macFrameworkNames = [
> +    "Cocoa" "CoreAudio" "IOKit" "OpenGL"
> +  ] ++ lib.optionals useSDL2 [
> +    "CoreFoundation"

```suggestion
    Cocoa CoreAudio IOKit OpenGL
  ] ++ lib.optionals useSDL2 [
    CoreFoundation
```
