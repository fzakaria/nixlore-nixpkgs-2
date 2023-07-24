From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mark go packages which vendor directory can't be recreated broken
Date: Mon, 24 Jul 2023 09:48:11 +0000
Message-ID: <245159.rc1272015269@nixpkgs.nixlore.dev>
In-Reply-To: <245159.patch.16f6c817ed79@nixpkgs.nixlore.dev>
References: <245159@nixpkgs.nixlore.dev> <245159.patch.16f6c817ed79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245159#discussion_r1272015269
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -161,5 +161,8 @@ buildGoModule rec {
>      description = "Go compiler for small places";
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ Madouura muscaln ];
> +    # vendor can't be recreated and fails with:
> +    #   error: illegal path references in fixed-output derivation '/nix/store/......-tinygo-0.26.0-go-modules.drv'

@SuperSandro2000 can you explain how you got this error ? 

I recently tried updating tinygo and I kept getting vendor hash mismatch, so maybe its related
