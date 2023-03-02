From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Thu, 02 Mar 2023 17:45:24 +0000
Message-ID: <218870.rc1123501528@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1123416521@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1123416521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1123501528
X-GitHub-Login: Uthar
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

OK, I made it so it always takes the latest Quicklisp version https://github.com/NixOS/nixpkgs/pull/218870/commits/74892f2e755965a5541f0895e69a5d4d5c224713
