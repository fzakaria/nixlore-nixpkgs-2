From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: resolve wrapper load-path at build time
Date: Sun, 10 Oct 2021 15:19:18 +0000
Message-ID: <141186.rc725655026@nixpkgs.nixlore.dev>
In-Reply-To: <141186.patch.3247e7574164@nixpkgs.nixlore.dev>
References: <141186@nixpkgs.nixlore.dev> <141186.patch.3247e7574164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141186#discussion_r725655026
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -165,8 +165,14 @@ runCommand
>            (add-to-list 'native-comp-eln-load-path "$out/share/emacs/native-lisp/")
>          ''}
>          EOF
> -        # Link subdirs.el from the emacs distribution
> -        ln -s $emacs/share/emacs/site-lisp/subdirs.el -T $subdirs
> +
> +        # Generate a subdirs.el that adds all packages to load-path.
> +        echo    "(setq load-path (append '(\"$out/share/emacs/site-lisp\")" > "$subdirs"

I want to clean up the generation code a bit. Think of it as a PoC for now.
