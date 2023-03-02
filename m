From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Thu, 02 Mar 2023 16:48:52 +0000
Message-ID: <218870.rc1123416521@nixpkgs.nixlore.dev>
In-Reply-To: <218870.patch.092acca8b3b6@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.patch.092acca8b3b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1123416521
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/import/main.lisp b/pkgs/development/lisp-modules/import/main.lisp
> @@ -0,0 +1,42 @@
> [...]
> +          (truename "packages.sqlite")))
> +
> +(defun gen-nix-file ()
> +  (database->nix-expression *sqlite* "imported.nix")
> +  (format t "Dumped nix file to ~a~%"
> +          (truename "imported.nix")))
> +
> +(defun main ()

Maybe add support for using the latest quicklisp release if a command-line flag is passed? 

If we already want `@var@` substitutions, we could at least control the version used via something Nix-visible. Or just keep the current quicklisp package, and use version from there.
