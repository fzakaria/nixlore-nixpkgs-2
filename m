From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: no relation to mesa so set platforms directly
Date: Mon, 27 Jun 2022 07:38:58 +0000
Message-ID: <179283.rc907069101@nixpkgs.nixlore.dev>
In-Reply-To: <179283.patch.99cf9296092b@nixpkgs.nixlore.dev>
References: <179283@nixpkgs.nixlore.dev> <179283.patch.99cf9296092b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179283#discussion_r907069101
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mu/default.nix b/pkgs/tools/networking/mu/default.nix
> @@ -50,6 +50,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.djcbsoftware.nl/code/mu/";
>      changelog = "https://github.com/djcb/mu/releases/tag/v${version}";
>      maintainers = with maintainers; [ antono chvp peterhoeg ];
> -    platforms = platforms.mesaPlatforms;
> +    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

I don't think it's very common to list specific platforms here. The `platforms.unix` list makes more sense here I think?
