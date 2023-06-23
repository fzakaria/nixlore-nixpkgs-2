From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php83: init at 8.3.0alpha2
Date: Fri, 23 Jun 2023 20:42:19 +0000
Message-ID: <239151.rc1240366769@nixpkgs.nixlore.dev>
In-Reply-To: <239151.patch.deec813d2159@nixpkgs.nixlore.dev>
References: <239151@nixpkgs.nixlore.dev> <239151.patch.deec813d2159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239151#discussion_r1240366769
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -625,5 +629,7 @@ lib.makeScope pkgs.newScope (self: with self; {
>        # Produce the final attribute set of all extensions defined.
>      in
>      builtins.listToAttrs namedExtensions
> -  );
> +  ) // lib.optionalAttrs (!(lib.versionAtLeast php.version "8.3")) {

You can use `lib.versionOlder`
