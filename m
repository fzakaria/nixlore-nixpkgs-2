From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Thu, 02 Mar 2023 17:28:39 +0000
Message-ID: <218870.rc1123476807@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1123416521@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1123416521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1123476807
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

I think having a version pin that is not complete enough for fixed-output derivation, not auto-updatable, not command-line controllable, and not visible from Nix, oh and also it is in the middle of a source file with some meaningful code too — it is too much. If we update is in a source file, while not just keep the quicklisp package and take files from there? And then an auto-updater can be added some day.
