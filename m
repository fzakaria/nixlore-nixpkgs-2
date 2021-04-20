From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runLaTeX: added dependency search path argument.
Date: Tue, 20 Apr 2021 09:12:26 +0000
Message-ID: <119883.rc616497810@nixpkgs.nixlore.dev>
In-Reply-To: <119883.rc616095102@nixpkgs.nixlore.dev>
References: <119883@nixpkgs.nixlore.dev> <119883.rc616095102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119883#discussion_r616497810
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/nix/default.nix b/pkgs/tools/typesetting/tex/nix/default.nix
> @@ -63,17 +64,20 @@ rec {
>              { rootFile = baseNameOf (toString rootFile); src = key; }
>              "${pkgs.perl}/bin/perl ${./find-includes.pl}");
>  
> +          searchPath' = [(dirOf key)] ++ searchPath;

For my use case, it doesn't really matter either way.

What I am doing is: creating a separate derivation which calls `lhs2TeX` with the root `.tex` file as input. I want to be able to import other local files in my resulting root `.tex`. I don't want to analyze and copy the dependencies in the `lhs2TeX` derivation as it is duplicate work and wastes space.

Aside: I create a custom derivation because I think the current `lhs2TeX` functions from nixpkgs don't work, but that is a separate problem.
