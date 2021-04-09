From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: 0.5.0 -> 0.6.0; fix darwin build
Date: Fri, 09 Apr 2021 02:28:34 +0000
Message-ID: <118875.rc610294227@nixpkgs.nixlore.dev>
In-Reply-To: <118875.patch.89e0e50e19b0@nixpkgs.nixlore.dev>
References: <118875@nixpkgs.nixlore.dev> <118875.patch.89e0e50e19b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118875#discussion_r610294227
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
> @@ -15,15 +16,17 @@
> [...]
>      owner = "ajeetdsouza";
>      repo = "zoxide";
>      rev = "v${version}";
> -    sha256 = "143lh94mw31pm9q7ib63h2k842g3h222mdabhf25hpb19lka2w5y";
> +    sha256 = "sha256-ZeGFsVBpEhKi4EIhpQlCuriFzmHAgLYw3qE/zqfyqgU=";
>    };
>  
> +  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];

Just want to mention I know about `lib.optional` but I prefer `lib.optionals` here as it is more extensible
