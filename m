From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Emacs deps info
Date: Tue, 25 Apr 2023 11:15:25 +0000
Message-ID: <226870.rc1176366465@nixpkgs.nixlore.dev>
In-Reply-To: <226870.patch.47808af49502@nixpkgs.nixlore.dev>
References: <226870@nixpkgs.nixlore.dev> <226870.patch.47808af49502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226870#discussion_r1176366465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -235,7 +242,13 @@ runCommand
> [...]
> +    for dir in applications icons man emacs; do
>        ln -s $emacs/share/$dir $out/share/$dir
>      done
> +
> +    # Link info files from both Emacs and its packages:
> +    mkdir $out/share/info
> +    $lndir/bin/lndir -silent "$emacs/share/info" "$out/share/info"
> +    $lndir/bin/lndir -silent "$deps/share/info" "$out/share/info"

```suggestion
    lndir -silent "$emacs/share/info" "$out/share/info"
    lndir -silent "$deps/share/info" "$out/share/info"
```
