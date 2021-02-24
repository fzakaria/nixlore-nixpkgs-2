From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/php-packages: fix types
Date: Wed, 24 Feb 2021 10:33:30 +0000
Message-ID: <114210.rc581844105@nixpkgs.nixlore.dev>
In-Reply-To: <114210.patch.22bf2d03315e@nixpkgs.nixlore.dev>
References: <114210@nixpkgs.nixlore.dev> <114210.patch.22bf2d03315e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114210#discussion_r581844105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -398,7 +402,7 @@ lib.makeScope pkgs.newScope (self: with self; {
>          buildInputs = [ pcre' ] ++ lib.optionals (lib.versionAtLeast php.version "8.0") [
>            valgrind.dev
>          ];
> -        patches = [] ++ lib.optional (lib.versionOlder php.version "7.4") [
> +        patches = [] ++ lib.optionals (lib.versionOlder php.version "7.4") [

```suggestion
        patches = lib.optionals (lib.versionOlder php.version "7.4") [
```
