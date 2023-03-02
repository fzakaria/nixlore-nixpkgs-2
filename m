From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Thu, 02 Mar 2023 18:14:03 +0000
Message-ID: <218870.rc1123533027@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1123454679@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1123454679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1123533027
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

I did it locally.  It affected 363 names. Hmm. I'm not sure if this is good. It results in a name such as `cl-glfw-opengl-nv_underscore_vertex_underscore_buffer_underscore_unified_underscore_memory` which is very long. Do you think we can skip replacing `_` with `_underscore_`?
