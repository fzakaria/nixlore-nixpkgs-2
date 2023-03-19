From: "lstrojny" <lstrojny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set PHP_INI_SCAN_DIR only if not set
Date: Sun, 19 Mar 2023 11:20:46 +0000
Message-ID: <221845.rc1141335772@nixpkgs.nixlore.dev>
In-Reply-To: <221845.rc1141032683@nixpkgs.nixlore.dev>
References: <221845@nixpkgs.nixlore.dev> <221845.rc1141032683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221845#discussion_r1141335772
X-GitHub-Login: lstrojny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -141,7 +141,7 @@ let
>            phpWithExtensions = symlinkJoin {
>              name = "php-with-extensions-${version}";
>              inherit (php) version;
> -            nativeBuildInputs = [ makeWrapper ];
> +            nativeBuildInputs = [ makeBinaryWrapper ];

No, there shouldn't be a difference for the particular case. Using the binary wrapper allows using it in a shebang on darwin because execvp doesn't like shell scripts. Do you want me to split the commits?
