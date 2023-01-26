From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 20:26:03 +0000
Message-ID: <212684.rc1088307023@nixpkgs.nixlore.dev>
In-Reply-To: <212684.rc1088287798@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.rc1088287798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088307023
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -148,42 +148,19 @@ in rec {
> [...]
> -            inherit markdown-it-py;
> -            disableTests = true;
> -          };
> -        in [
> -          markdown-it-py
> -          mdit-py-plugins
> -        ]))
> +      pkgs.nixos-render-docs

don't think so--the problem with the installer turned out to be that some options (correctly!) use `${options.foo.thing}` to refer to themselves, which caused a discrepancy in the tests since those don't have nixos as their top-level module type. they're more like an `attrsOf` nixos, which changed those descriptions and thus the manual.
