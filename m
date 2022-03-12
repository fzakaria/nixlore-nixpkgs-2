From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add support for Apple M1
Date: Sat, 12 Mar 2022 15:59:54 +0000
Message-ID: <160115.rc825318379@nixpkgs.nixlore.dev>
In-Reply-To: <160115.patch.5497a9278617@nixpkgs.nixlore.dev>
References: <160115@nixpkgs.nixlore.dev> <160115.patch.5497a9278617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160115#discussion_r825318379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/linux.nix b/pkgs/applications/editors/jetbrains/linux.nix
> @@ -3,17 +3,15 @@
> [...]
> +let loName = toLower productShort;
> +    hiName = toUpper productShort;
>      mainProgram = concatStringsSep "-" (init (splitString "-" name));
>      vmoptsName = loName
> -               + ( if (with stdenv.hostPlatform; (is32bit || isDarwin))
> -                   then ""
> -                   else "64" )
> +               + ( lib.optionalString stdenv.hostPlatform.is64bit "64" )

```suggestion
               + lib.optionalString stdenv.hostPlatform.is64bit "64"
```
