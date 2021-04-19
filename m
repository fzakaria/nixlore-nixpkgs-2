From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runLaTeX: added dependency search path argument.
Date: Mon, 19 Apr 2021 18:53:25 +0000
Message-ID: <119883.rc616095102@nixpkgs.nixlore.dev>
In-Reply-To: <119883.patch.f442957911c2@nixpkgs.nixlore.dev>
References: <119883@nixpkgs.nixlore.dev> <119883.patch.f442957911c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119883#discussion_r616095102
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/nix/default.nix b/pkgs/tools/typesetting/tex/nix/default.nix
> @@ -63,17 +64,20 @@ rec {
>              { rootFile = baseNameOf (toString rootFile); src = key; }
>              "${pkgs.perl}/bin/perl ${./find-includes.pl}");
>  
> +          searchPath' = [(dirOf key)] ++ searchPath;

This makes `dirOf key` take precedence over `searchPath`, do we want that?
