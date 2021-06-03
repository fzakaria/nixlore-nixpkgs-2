From: "haskie-lambda" <haskie-lambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 03 Jun 2021 11:40:51 +0000
Message-ID: <125350.rc644720396@nixpkgs.nixlore.dev>
In-Reply-To: <125350.rc644549296@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.rc644549296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r644720396
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +let 
> +  typedbVersion = "2.1.1";
> +  typedbDirLinux = "typedb-all-linux-${typedbVersion}";
> +  typedbDirMac = "typedb-all-mac-${typedbVersion}";
> +  typedbDirWindows = "typedb-all-windows-${typedbVersion}";
> +  typedbDir = if stdenv.hostPlatform.isWindows then typedbDirWindows
> +              else if stdenv.isDarwin          then typedbDirMac
> +                                               else typedbDirLinux;

However, line 8 throws an error:
```
error: attempt to call something which is not a function but a set, at /home/faebl/programming/grakn_haskell/lastStart/nixpkgs/pkgs/servers/typedb/default.nix:28:19
(use '--show-trace' to show detailed location information)
```
why can't I do this 'dynamic selection' from an attribute set here? (see the new code in the commit)
