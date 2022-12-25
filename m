From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-builder: fix test after gtk4 4.8.3 bump
Date: Sun, 25 Dec 2022 17:23:52 +0000
Message-ID: <207658.rc1056979821@nixpkgs.nixlore.dev>
In-Reply-To: <207658.patch.6e8dd6c35beb@nixpkgs.nixlore.dev>
References: <207658@nixpkgs.nixlore.dev> <207658.patch.6e8dd6c35beb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207658#discussion_r1056979821
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
> @@ -129,7 +129,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    checkPhase = ''
> -    export NO_AT_BRIDGE=1
> +    export NO_AT_BRIDGE=1 GTK_A11Y=none

`NO_AT_BRIDGE` should not be needed with GTK 4 since it no longer uses AT-SPI2-ATK.

```suggestion
    GTK_A11Y=none \
```
