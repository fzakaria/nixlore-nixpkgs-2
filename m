From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] burpsuite: 2020.1 -> 2020.9.2
Date: Fri, 27 Nov 2020 09:29:34 +0000
Message-ID: <100677.rc531480533@nixpkgs.nixlore.dev>
In-Reply-To: <100677.patch.d389059c3bff@nixpkgs.nixlore.dev>
References: <100677@nixpkgs.nixlore.dev> <100677.patch.d389059c3bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100677#discussion_r531480533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/burpsuite/default.nix b/pkgs/tools/networking/burpsuite/default.nix
> @@ -1,23 +1,26 @@
> -{ stdenv, fetchurl, jre, runtimeShell }:
> +{ stdenv, fetchurl, jre, writeShellScript, chromium }:
>  
>  let
> -  version = "2020.1";
> +  version = "2020.9.2";
> +  embeddedChrome = "85.0.4183.121-1";
> +  # Chrome version can be found using:  unzip -p burpsuite.jar chromium.properties

```suggestion
  # Chrome version can be found using:  unzip -p burpsuite.jar chromium.properties
  embeddedChrome = "85.0.4183.121-1";
```
Does this need a bump when updating?

Also please do a force push to re-eval ofborg which had some kind of error.
