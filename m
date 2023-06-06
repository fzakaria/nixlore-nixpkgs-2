From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Emacs refactor - Round II
Date: Tue, 06 Jun 2023 04:45:52 +0000
Message-ID: <235859.rc1218888324@nixpkgs.nixlore.dev>
In-Reply-To: <235859.rc1217624718@nixpkgs.nixlore.dev>
References: <235859@nixpkgs.nixlore.dev> <235859.rc1217624718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235859#discussion_r1218888324
X-GitHub-Login: adisbladis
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

As the `lib.` prefix doesn't really convey anything useful when calling `optionalString` I'd also prefer the `inherit` approach.
Either at the first scope where `optionalString` is used or at the top-level scope.

I don't have a super strong feeling on this and think that both prefixing and inherit is a massive improvement over using with.
