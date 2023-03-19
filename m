From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set PHP_INI_SCAN_DIR only if not set
Date: Sun, 19 Mar 2023 11:29:53 +0000
Message-ID: <221845.rc1141337243@nixpkgs.nixlore.dev>
In-Reply-To: <221845.rc1141032683@nixpkgs.nixlore.dev>
References: <221845@nixpkgs.nixlore.dev> <221845.rc1141032683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221845#discussion_r1141337243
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

Yeah, since it is unrelated to this change, a separate commit with explanation would be better.
