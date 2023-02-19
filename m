From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Sun, 19 Feb 2023 17:47:12 +0000
Message-ID: <216051.rc1111292049@nixpkgs.nixlore.dev>
In-Reply-To: <216051.rc1111290109@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.rc1111290109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1111292049
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/builder.lisp b/pkgs/development/lisp-modules/builder.lisp
> @@ -0,0 +1,14 @@
> +(in-package :cl-user)
> +(load "@asdf@")
> +
> +(defun load-systems ()
> +  (handler-case
> +      (let ((systems (uiop:getenv "systems")))

(unless this is strictly for in-Nix-build use)
