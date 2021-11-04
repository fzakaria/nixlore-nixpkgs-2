From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connmanMinimal: fix cross
Date: Thu, 04 Nov 2021 08:32:02 +0000
Message-ID: <144512.rc742624136@nixpkgs.nixlore.dev>
In-Reply-To: <144512.rc742568149@nixpkgs.nixlore.dev>
References: <144512@nixpkgs.nixlore.dev> <144512.rc742568149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144512#discussion_r742624136
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/connman.nix b/pkgs/tools/networking/connman/connman.nix
> @@ -67,16 +67,17 @@ stdenv.mkDerivation rec {
> [...]
> +  ;
>  
>    nativeBuildInputs = [
>      pkg-config
>      file
>    ]
>      ++ optionals (enablePolkit) [ polkit ]
>      ++ optionals (enablePptp) [ pptp ppp ]

More informative how?  It's obvious from the diff I moved stuff from `nativeBuildInputs` to `buildInputs`, so the only thing I could explain is the difference between `buildInputs` and `nativeBuildInputs`, but it doesn't make sense to do that for every single commit I do that fixes cross-compilation — that's what the manual's for.
