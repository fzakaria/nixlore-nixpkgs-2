From: "anti-social" <anti-social@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rye: unstable-2023-04-23 -> 0.6.0
Date: Mon, 05 Jun 2023 11:56:03 +0000
Message-ID: <235615.rc1217965581@nixpkgs.nixlore.dev>
In-Reply-To: <235615.rc1216565508@nixpkgs.nixlore.dev>
References: <235615@nixpkgs.nixlore.dev> <235615.rc1216565508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235615#discussion_r1217965581
X-GitHub-Login: anti-social
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
> @@ -9,24 +11,40 @@
> [...]
>    buildInputs = [
> +    git
>      openssl
>    ]
>    ++ lib.optional stdenv.isDarwin SystemConfiguration;
>  
> +  nativeCheckInputs = [ git ];
> +

`rye` depends on `git` in runtime. However it seems it is an optional dependency: https://github.com/mitsuhiko/rye/blob/11b3f8190c3e196c3c4e851c87396217004570a5/rye/src/cli/init.rs#L266
