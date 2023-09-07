From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: allow using as shebang on darwin (`#!/... --script`)
Date: Thu, 07 Sep 2023 06:06:05 +0000
Message-ID: <253227.rc1318122900@nixpkgs.nixlore.dev>
In-Reply-To: <253227.patch.300fa2f8f260@nixpkgs.nixlore.dev>
References: <253227@nixpkgs.nixlore.dev> <253227.patch.300fa2f8f260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253227#discussion_r1318122900
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -193,33 +193,40 @@ runCommand
> [...]
>          --subst-var prog
> -      chmod +x $out/bin/$progname
> +      chmod +x $out/bin/.$progname-wrapped
> +      # Create a “NOP” binary wrapper for the pure sake of it becoming a
> +      # non-shebang, actual binary. See the makeBinaryWrapper docs for rationale
> +      # (summary: it allows you to use emacs as a shebang itself on Darwin,
> +      # e.g. #!$ {emacs}/bin/emacs --script)
> +      makeBinaryWrapper $out/bin/.$progname-wrapped $out/bin/$progname

Why not use `wrapProgram` instead of dealing with names manually?
