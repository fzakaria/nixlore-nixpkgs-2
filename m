From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set PHP_INI_SCAN_DIR only if not set
Date: Sat, 18 Mar 2023 15:11:34 +0000
Message-ID: <221845.rc1141032683@nixpkgs.nixlore.dev>
In-Reply-To: <221845.patch.e81872b9f437@nixpkgs.nixlore.dev>
References: <221845@nixpkgs.nixlore.dev> <221845.patch.e81872b9f437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221845#discussion_r1141032683
X-GitHub-Login: jtojnar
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

Is there behavioural difference with a binary wrapper? If not perhaps split it into a separate commit with its own rationale.
