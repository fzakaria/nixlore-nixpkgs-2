From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: allow using as shebang on darwin (`#!/... --script`)
Date: Wed, 06 Sep 2023 16:32:58 +0000
Message-ID: <253227.rc1317552958@nixpkgs.nixlore.dev>
In-Reply-To: <253227.patch.300fa2f8f260@nixpkgs.nixlore.dev>
References: <253227@nixpkgs.nixlore.dev> <253227.patch.300fa2f8f260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253227#discussion_r1317552958
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -193,33 +193,40 @@ runCommand
> [...]
>      done
>  
>      # Wrap MacOS app
>      # this has to pick up resources and metadata
>      # to recognize it as an "app"
>      if [ -d "$emacs/Applications/Emacs.app" ]; then
> -      mkdir -p $out/Applications/Emacs.app/Contents/MacOS
> +      app=/Applications/Emacs.app/Contents/MacOS

Why not:

```suggestion
      contentsDir=/Applications/Emacs.app/Contents
```

and then use `$contentsDir`  everywhere?
