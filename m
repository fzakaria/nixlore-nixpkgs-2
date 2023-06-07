From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Emacs refactor - Round II
Date: Wed, 07 Jun 2023 15:53:42 +0000
Message-ID: <235859.rc1221838275@nixpkgs.nixlore.dev>
In-Reply-To: <235859.patch.e5e43e6beb41@nixpkgs.nixlore.dev>
References: <235859@nixpkgs.nixlore.dev> <235859.patch.e5e43e6beb41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235859#discussion_r1221838275
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -134,14 +136,15 @@ let
> [...]
>    env = {
>      NATIVE_FULL_AOT = "1";
>      LIBRARY_PATH = lib.concatStringsSep ":" libGccJitLibraryPaths;
>    };
>  } // {
>    pname = pname
>            + (if noGui then "-nox"
> +             else if (variant == "macport") then "-macport"

```suggestion
             else if variant == "macport" then "-macport"
```
