From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Thu, 02 Mar 2023 17:13:43 +0000
Message-ID: <218870.rc1123454679@nixpkgs.nixlore.dev>
In-Reply-To: <218870.patch.a0bdaf345b4e@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.patch.a0bdaf345b4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1123454679
X-GitHub-Login: 7c6f434c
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

I would also replace `_` with `_underscore_` for reversibility.
