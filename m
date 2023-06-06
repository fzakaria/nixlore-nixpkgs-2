From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Tue, 06 Jun 2023 15:07:41 +0000
Message-ID: <236278.rc1219825661@nixpkgs.nixlore.dev>
In-Reply-To: <236278.patch.a18dd04d4670@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev> <236278.patch.a18dd04d4670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#discussion_r1219825661
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ronin/default.nix b/pkgs/tools/security/ronin/default.nix
> @@ -12,8 +12,18 @@ bundlerApp {
> [...]
>      "ronin-web"
> +
> +    # ronin-code-asm is a ruby library, which depends on ruby-yasm.
> +    # ruby-yasm requires that yasm binary is in $PATH
> +    "yasm"
>    ];
>  
> +  buildInputs = [ pkgs.yasm ];

Explicitly listing `buildInputs` is (as far as I understand it) an anti-pattern. I personally appreciate the added explicitness of it all, but nix has plenty of information to go on by simply listing it in `postBuild` as part of the `makeWrapper` call.
