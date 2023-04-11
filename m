From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbcl: cleanup old versions
Date: Tue, 11 Apr 2023 17:59:04 +0000
Message-ID: <209024.rc1163158416@nixpkgs.nixlore.dev>
In-Reply-To: <209024.rc1162065123@nixpkgs.nixlore.dev>
References: <209024@nixpkgs.nixlore.dev> <209024.rc1162065123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209024#discussion_r1163158416
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
> @@ -4,7 +4,9 @@
>  , wrapLisp
>  # Broken on newer versions:
>  # https://gitlab.common-lisp.net/clpm/clpm/-/issues/51
> -, sbcl_2_0_8
> +# Once that bug is fixed, replace this with regular ‘sbcl’ and remove all
> +# references to sbcl 2.1.9 from nixpkgs, including from sbcl/2.x.nix.
> +, _sbcl_2_1_9

How about this (a3cb302b8a51ad35bf79ab4086d9e2d73278270d)? Because the `wrapLisp` function itself doesn't provide an .override, you can directly access the `.override` provided by callpackage on the underlying sbcl call to 2.x.nix. Long story short: you can just import 2.1.9 directly in clpm, from 2.x.nix, without going through all-packages. This gets us half-way there.
