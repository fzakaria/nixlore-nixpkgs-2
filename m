From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Wed, 07 Jun 2023 16:54:49 +0000
Message-ID: <236278.rc1221914416@nixpkgs.nixlore.dev>
In-Reply-To: <236278.rc1219825661@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev> <236278.rc1219825661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#discussion_r1221914416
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

My understanding of it is that because Nix can infer `buildInputs` from context, you should rarely need to set it explicitly. I really don't think this *must* change for this update but it was worth pointing out.
