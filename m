From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigervnc: add support for darwin
Date: Tue, 31 May 2022 20:00:52 +0000
Message-ID: <173797.rc886082321@nixpkgs.nixlore.dev>
In-Reply-To: <173797.patch.1d75d656e002@nixpkgs.nixlore.dev>
References: <173797@nixpkgs.nixlore.dev> <173797.patch.1d75d656e002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173797#discussion_r886082321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/tigervnc/default.nix b/pkgs/tools/admin/tigervnc/default.nix
> @@ -31,14 +44,24 @@ stdenv.mkDerivation rec {
> [...]
>  
>      cp unix/xserver21.1.1.patch unix/xserver211.patch
>      source_top="$(pwd)"
> +  '' + ''
> +    # On Mac, do not build a .dmg
> +    # (remove the commands starting with hdiutil up through the second
> +    #  occurrence of $VERSION.dmg)
> +    # Instead, copy the .app to the source dir

```suggestion
    # On Mac, do not build a .dmg, instead copy the .app to the source dir
```
