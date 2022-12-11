From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supabase-cli: init at 1.27.0
Date: Sun, 11 Dec 2022 23:20:39 +0000
Message-ID: <202085.rc1045315086@nixpkgs.nixlore.dev>
In-Reply-To: <202085.rc1045111276@nixpkgs.nixlore.dev>
References: <202085@nixpkgs.nixlore.dev> <202085.rc1045111276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202085#discussion_r1045315086
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/supabase-cli/default.nix b/pkgs/development/tools/supabase-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  doCheck = false; # tests are trying to connect to localhost
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    rm ${placeholder "out"}/bin/{codegen,docgen,listdep}
> +    mv ${placeholder "out"}/bin/{cli,supabase}

Did I remember that wrongly or was the usage of `$out` instead of `placeholder "out"` discouraged?
