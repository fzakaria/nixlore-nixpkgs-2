From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Fri, 10 Mar 2023 17:05:09 +0000
Message-ID: <218870.rc1132631919@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1123416521@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1123416521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1132631919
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

I think for practical purposes yes, there are some people with huge global ideas who will be unhappy about lack of the pinned options, but I am currently busy conspiciously not buying their bridge anyway.
