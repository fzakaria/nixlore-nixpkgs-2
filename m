From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] guacamole: init at 1.4.0
Date: Tue, 08 Nov 2022 20:16:44 +0000
Message-ID: <184255.rc1017074386@nixpkgs.nixlore.dev>
In-Reply-To: <184255.patch.660f42ddfba1@nixpkgs.nixlore.dev>
References: <184255@nixpkgs.nixlore.dev> <184255.patch.660f42ddfba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184255#discussion_r1017074386
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22360,6 +22360,8 @@ with pkgs;
>  
>    graph-cli = callPackage ../tools/graphics/graph-cli { };
>  
> +  guacamole = callPackage ../servers/guacamole { };

It seems like there are some issues with openssl 3 so I changed this to
`guacamole = callPackage ../servers/guacamole { openssl = pkgs.openssl_1_1; };`
... to get it working
