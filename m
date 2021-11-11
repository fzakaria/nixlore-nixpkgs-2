From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml: consistent minimum OCaml variable
Date: Thu, 11 Nov 2021 13:15:16 +0000
Message-ID: <144736.rc747489422@nixpkgs.nixlore.dev>
In-Reply-To: <144736.patch.63b34923bdc3@nixpkgs.nixlore.dev>
References: <144736@nixpkgs.nixlore.dev> <144736.patch.63b34923bdc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144736#discussion_r747489422
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/default.nix b/pkgs/build-support/ocaml/default.nix
> @@ -1,20 +1,25 @@
> [...]
> -  setupHook ? null,
> -  meta ? {}, ...
> +{ name
> +, version
> +, nativeBuildInputs ? [ ]
> +, createFindlibDestdir ? true
> +, dontStrip ? true
> +, minimumOCamlVersion ? null

Can we have the old attribute throwing an error when set with the hint to switch to the new attribute name?
This would help nixpkgs user a lot.
