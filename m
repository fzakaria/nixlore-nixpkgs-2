From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: allow using as shebang on darwin (`#!/... --script`)
Date: Thu, 07 Sep 2023 05:15:59 +0000
Message-ID: <253227.rc1318092426@nixpkgs.nixlore.dev>
In-Reply-To: <253227.patch.300fa2f8f260@nixpkgs.nixlore.dev>
References: <253227@nixpkgs.nixlore.dev> <253227.patch.300fa2f8f260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253227#discussion_r1318092426
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -193,33 +193,40 @@ runCommand
>      # Wrap emacs and friends so they find our site-start.el before the original.
>      for prog in $emacs/bin/*; do # */
>        local progname=$(basename "$prog")
> -      rm -f "$out/bin/$progname"
> +      rm -f "$out/bin/$progname" "$out/bin/.$progname-wrapped"

This line seems to be unneeded.
```suggestion
```
