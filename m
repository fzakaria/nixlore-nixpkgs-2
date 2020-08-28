From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildGoModule/buildGoPackage: Remove go references from lib,libexec
Date: Fri, 28 Aug 2020 12:16:58 +0000
Message-ID: <96538.rc479218288@nixpkgs.nixlore.dev>
In-Reply-To: <96538.patch.eab48f5a1bff@nixpkgs.nixlore.dev>
References: <96538@nixpkgs.nixlore.dev> <96538.patch.eab48f5a1bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96538#discussion_r479218288
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
> @@ -211,8 +211,7 @@ let
>      '';
>  
>      preFixup = preFixup + ''
> -      find $out/bin -type f -exec ${removeExpr removeReferences} '{}' + || true
> -      find $out/libexec -type f -exec ${removeExpr removeReferences} '{}' + || true
> +      find $out/{bin,libexec,lib} -type f 2>/dev/null | xargs -r -n 1 ${removeExpr removeReferences} || true

Why `-n 1`? Depending on the amount of binaries, using multiple args could save a significant amount of processes. The original version with `-exec … {} +` used multiple args too.
