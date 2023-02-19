From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Sun, 19 Feb 2023 15:34:48 +0000
Message-ID: <216051.rc1111262776@nixpkgs.nixlore.dev>
In-Reply-To: <216051.rc1111250951@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.rc1111250951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1111262776
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/default.nix b/pkgs/development/lisp-modules/default.nix
> @@ -0,0 +1,299 @@
> [...]
> +        | xargs rm -fv || true
> +      '';
> +
> +      dontPatchShebangs = true;
> +
> +      # Not sure if it's needed, but caused problems with SBCL
> +      # save-lisp-and-die binaries in the past
> +      dontStrip = true;

SBCL still appends (in the file concatenation sense) the «image» after the small runtime kernel, strip will still remove it, and I don't see either side changing the behaviour anytime soon.
