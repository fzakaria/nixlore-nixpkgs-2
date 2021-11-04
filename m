From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connmanMinimal: fix cross
Date: Thu, 04 Nov 2021 06:33:16 +0000
Message-ID: <144512.rc742568149@nixpkgs.nixlore.dev>
In-Reply-To: <144512.patch.e76aa52b2f42@nixpkgs.nixlore.dev>
References: <144512@nixpkgs.nixlore.dev> <144512.patch.e76aa52b2f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144512#discussion_r742568149
X-GitHub-Login: doronbehar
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

Now that I'm thinking about it, it's a bit surprising these are not in `buildInputs`.. Could you share the `nix build` command you tried to run that without the patch?
