From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csvq: init at 1.17.11
Date: Sun, 29 Jan 2023 00:28:02 +0000
Message-ID: <212722.rc1089838261@nixpkgs.nixlore.dev>
In-Reply-To: <212722.patch.3432428bf71f@nixpkgs.nixlore.dev>
References: <212722@nixpkgs.nixlore.dev> <212722.patch.3432428bf71f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212722#discussion_r1089838261
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/csvq/default.nix b/pkgs/development/tools/csvq/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "SQL-like query language for CSV";
> +    homepage = "https://mithrandie.github.io/csvq/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ tomodachi94 ];
> +    platforms = platforms.linux ++ platforms.darwin;

I think we can drop this `platforms` attribute to use the default one of `buildGoModule`, it does not like there is something specific to the platform.
