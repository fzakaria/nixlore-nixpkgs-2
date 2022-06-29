From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Wed, 29 Jun 2022 11:02:12 +0000
Message-ID: <175649.rc909494568@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.734d7df2351a@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.734d7df2351a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r909494568
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -471,13 +489,13 @@ lib.extendDerivation
>         args = [ "-c" "export > $out" ];
>       });
>  
> -     inherit meta passthru overrideAttrs;
> +     inherit meta passthru env overrideAttrs;

We should stop exporting implementation details as attributes. A package caller doesn't need to know about `env`, and if they do, it's because either 
 - they need something specific that _should_ be exported. Can be done with `passthru`.
 - they're troubleshooting in the repl. They can use `overrideAttrs` to export `env` temporarily with `passthru`.
