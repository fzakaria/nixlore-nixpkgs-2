From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Emacs refactor - Round II
Date: Mon, 05 Jun 2023 12:45:19 +0000
Message-ID: <235859.rc1218023441@nixpkgs.nixlore.dev>
In-Reply-To: <235859.rc1217624718@nixpkgs.nixlore.dev>
References: <235859@nixpkgs.nixlore.dev> <235859.rc1217624718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235859#discussion_r1218023441
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -110,10 +101,10 @@ runCommand
>          }
>          mkdir -p $out/bin
>          mkdir -p $out/share/emacs/site-lisp
> -        ${optionalString nativeComp ''
> +        ${lib.optionalString withNativeCompilation ''

We're going to need an RFC on this, aren't we.
