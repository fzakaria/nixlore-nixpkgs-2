From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Fri, 10 Mar 2023 18:21:14 +0000
Message-ID: <218870.rc1132726771@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1123454679@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1123454679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1132726771
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/import/nix.lisp b/pkgs/development/lisp-modules/import/nix.lisp
> @@ -0,0 +1,81 @@
> [...]
> +(defun nix-string (object)
> +  (format nil "\"~a\"" object))
> +
> +(defun nixify-symbol (string)
> +  (flet ((fix-special-chars (str)
> +           (replace-regexes '("[+]$" "[+][/]" "[+]" "[.]" "[/]")
> +                            '("_plus" "_plus/" "_plus_" "_dot_" "_slash_")
> +                            str)))

OK, added ~[57563cf](https://github.com/NixOS/nixpkgs/pull/218870/commits/57563cf8f0126169809259124cf905c429820f22)~ a0bdaf345b4e38eabc7d6df8f48c440323b4b373
