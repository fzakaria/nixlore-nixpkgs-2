From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: run using the default jre
Date: Mon, 22 Feb 2021 08:15:14 +0000
Message-ID: <113914.rc580052854@nixpkgs.nixlore.dev>
In-Reply-To: <113914.rc579908632@nixpkgs.nixlore.dev>
References: <113914@nixpkgs.nixlore.dev> <113914.rc579908632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113914#discussion_r580052854
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/editors.nix b/pkgs/applications/misc/sweethome3d/editors.nix
> @@ -1,5 +1,17 @@
> [...]
> +, fetchcvs
> +, makeWrapper
> +, makeDesktopItem
> +# sweethome3d 6.4.2 does not yet build with jdk 9 and later.
> +# this is fixed on trunk (7699?) but let's build with jdk8 until then.
> +, jdk8
> +# it can run on the latest stable jre fine though
> +, jre

yes, it's used in the wrapper. This way the installed program only relies on the default jre (openjdk15 currently) and not on jdk8 (which is only used for building):

```
$ which sweethome3d-furniture-editor /nix/store/jmpgliklvawhq48v2a370y9y4wiysz7d-FurnitureLibraryEditor-1.19/bin/sweethome3d-furniture-editor
$ nix-store -q --tree /nix/store/jmpgliklvawhq48v2a370y9y4wiysz7d-FurnitureLibraryEditor-1.19 | grep openjdk
+---/nix/store/pcybcbgwm9bwaccj1wdrm6c0axfpc2iv-openjdk-15.0.1-ga
|   +---/nix/store/pcybcbgwm9bwaccj1wdrm6c0axfpc2iv-openjdk-15.0.1-ga [...]
```
